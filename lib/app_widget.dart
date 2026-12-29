import 'dart:async';

import 'package:kute/screens/home/components/kute_shell_bar.dart';
import 'package:kute/screens/shared/kute_bar_context.dart' show kuteBarScroll;
import 'package:kute/providers/active_shell_tab_provider.dart'
    show ActiveNavTab, activeShellTabProvider;
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/notifications/firebase.dart';
import 'package:kute/services/connector/connector_api.dart';
import 'package:kute/services/connector/connector_updates.dart';
import 'package:kute/screens/settings/connected_ais.dart';
import 'package:kute/screens/settings/connector_prompt.dart';
import 'package:kute/screens/settings/connector_inbox_alert.dart';
import 'package:kute/platform/connector_pair.dart';
import 'package:kute/screens/recovery/restore_secrets_screen.dart'
    show restoreSecretsReturnProvider;
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:kute/platform/wallet_shortcuts.dart';
import 'package:kute/services/secure/web_vault/web_vault.dart';
import 'package:kute/providers/current_route_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart'
    show polymarketTradingProvider;
import 'package:kute/providers/venue_sweeper_provider.dart'
    show venueSweeperProvider;
import 'package:kute/providers/usd_account_provider.dart'
    show usdBalanceCheckProvider;
import 'package:kute/models/settings_model.dart' show Settings, WalletConfig;
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/platform/web_edge_colors.dart';
import 'package:kute/platform/web_safe_area.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/providers/wallet_backup_provider.dart'
    show needsWalletBackup;
import 'package:kute/helpers/privacy_cover_bridge.dart';
import 'package:kute/screens/app_shell.dart'
    show applyShellTabLivePolicy, pauseShellLiveSockets, resumeShellLiveSockets;
import 'package:kute/screens/polymarket/components/floating_stream_player.dart';
import 'package:kute/services/secure/storage_bootstrap.dart'
    show storageBootStateProvider;
import 'package:kute/screens/shared/lock_overlay.dart';
import 'package:kute/screens/shared/web_biometric_offer.dart';
import 'package:kute/screens/shared/web_moved_notice.dart';
import 'package:kute/screens/shared/web_storage_warning.dart';
import 'package:kute/screens/shared/standing_orders_shell.dart';
import 'package:kute/screens/home/components/wallet_cards.dart'
    show WalletCardType, persistSelectedWalletCard, selectedWalletCardProvider;
import 'package:kute/services/background_sync_service.dart';
import 'package:kute/services/passkey_service.dart' show PasskeyService;
import 'package:kute/services/share_link_claims.dart';
import 'package:kute/services/share_links_store.dart';
import 'package:kute/services/share_targets.dart';
import 'package:kute/screens/share/share_target_opener.dart';
import 'package:kute/services/runtime_capabilities_service.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/theme/kute_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:posthog_flutter/posthog_flutter.dart';

import 'package:kute/l10n/generated/app_localizations.dart';
import 'package:kute/main.dart' show appColdStartStopwatch;
import './app_router.dart';
import 'package:kute/services/polymarket/order_poll_gate.dart';
import 'package:kute/services/platform/order_activity.dart';
import 'package:kute/services/platform/order_activity_binder.dart';

/// NavigatorObserver that (1) feeds the crash breadcrumb ring buffer
/// with screen NAMES only (no params — PII-free per the tracking rule)
/// and (2) fires the one-shot `app_cold_start` latency event the first
/// time the home route is reached. Wired alongside [PosthogObserver].
class _BreadcrumbObserver extends NavigatorObserver {
  bool _coldStartFired = false;

  void _record(Route<dynamic>? route) {
    final name = route?.settings.name;
    if (name == null || name.isEmpty) return;
    TrackingService.pushBreadcrumb(name);
    if (!_coldStartFired && name == 'home') {
      _coldStartFired = true;
      // First home render: emit cold-start latency from main()'s stamp.
      // Deferred to the next frame so the timing reflects the home tree
      // actually painting, and so we never emit from inside route work.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        appColdStartStopwatch.stop();
        TrackingService.appColdStart(
            latencyMs: appColdStartStopwatch.elapsedMilliseconds);
      });
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _record(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _record(previousRoute);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _record(newRoute);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _record(previousRoute);
}

class AppWidget extends ConsumerStatefulWidget {
  const AppWidget({super.key});

  @override
  ConsumerState<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends ConsumerState<AppWidget>
    with WidgetsBindingObserver {
  late final GoRouter _router;

  DateTime? _pauseTime;
  // Anchors the start of the current foreground session so a coarse
  // session-length bucket can be emitted on background. Set on resume;
  // seeded here so the initial foreground session (cold start → first
  // background) is also measured.
  DateTime _foregroundAt = DateTime.now();

  // Web: iOS reports the safe-area insets a moment after the page asks
  // for them (viewport-fit=cover, put back by flutter_bootstrap.js once
  // Flutter has replaced the viewport tag), and nothing rebuilds the root
  // when they arrive. Looked at again over the first seconds; a change
  // rebuilds, and the builder below reads them (web_safe_area.dart).
  EdgeInsets _webInsetsSeen = EdgeInsets.zero;

  void _watchWebSafeArea() {
    for (final ms in const [0, 300, 1000, 3000]) {
      Future<void>.delayed(Duration(milliseconds: ms), () {
        if (!mounted) return;
        final now = webSafeAreaInsets();
        if (now == _webInsetsSeen) return;
        setState(() => _webInsetsSeen = now);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if (kIsWeb) _watchWebSafeArea();
    // An order still being placed when the person leaves
    // (lib/services/platform/): the binder starts listening to today's
    // pending bet and trade now, and a tap on one of its notifications
    // opens the home's Activity list, including the tap that started
    // this process.
    ref.read(orderActivityBinderProvider);
    OrderActivity.onOpenActivity = _openActivityFromNotice;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final local = OrderActivity.local;
      if (local == null) return;
      unawaited(local.launchedFromNotice().then((yes) {
        if (yes) _openActivityFromNotice();
      }));
    });
    // Background sync (and any other route-aware service) needs to know
    // which screen the user is currently on. We feed the route name
    // through Riverpod via [currentRouteProvider], updated by an
    // observer attached to GoRouter. Using `ref.read` is safe inside a
    // navigation callback because pushes/pops happen between frames.
    final syncRouteObserver = SyncRouteObserver(
      onRouteChanged: (name) {
        if (!mounted) return;
        try {
          ref.read(currentRouteProvider.notifier).state = name;
        } catch (_) {}
      },
      // Popping back to an UNNAMED route means we're back over the nav
      // shell (its page carries no settings.name). Reset the route to
      // the active shell tab so the route-gated background pollers
      // (home 2 s sync loop, Polymarket poll pipeline, Spark push→sync)
      // resume instead of staying frozen on the closed sheet's name.
      onReturnedToUnnamed: () {
        if (!mounted) return;
        try {
          ref.read(currentRouteProvider.notifier).state =
              shellTabRouteName(ref.read(activeShellTabProvider));
        } catch (_) {}
      },
    );
    // Shell tab switches never traverse the root navigator (goBranch
    // swaps branch navigators inside the StatefulShellRoute), so the
    // observer above can't see them. Mirror the shell tab into the
    // route provider directly; fireImmediately seeds 'home' at boot so
    // the sync loop isn't gated off before the first navigation.
    // Crash context: the screen on top (named routes, and the shell tab's
    // route name when back over the nav shell or switching tabs).
    ref.listenManual<String?>(
      currentRouteProvider,
      (prev, next) => TrackingService.recordScreen(next),
      fireImmediately: true,
    );
    ref.listenManual<ActiveNavTab>(
      activeShellTabProvider,
      (prev, next) {
        TrackingService.setShellTab(next.name);
        // Deferred: fireImmediately invokes this synchronously inside
        // initState (mid first build), and tab writes land from
        // post-frame callbacks in AppShell — the microtask keeps every
        // provider write safely outside the build phase.
        scheduleMicrotask(() {
          if (!mounted) return;
          try {
            ref.read(currentRouteProvider.notifier).state =
                shellTabRouteName(next);
          } catch (_) {}
        });
      },
      fireImmediately: true,
    );
    // PostHog's GoRouter observer emits a `$screen` event on every
    // route push/pop. Pairs with the `PostHogWidget` wrapper below
    // (autocapture of taps + screens) for the funnel views.
    // Share links (services/share_link_claims.dart): the moment the
    // session is unlocked (a cold start past the PIN, the lock overlay
    // down, onboarding done) open a parked `/c/{id}` claim and pay the
    // links this wallet's recipients claimed. A claim that arrives while
    // unlocked (AppsFlyer UDL parks it) opens on the store's own signal.
    // Web seed vault: the decrypted vault key lives only while the session
    // is unlocked. A lock, an auto-lock, the PIN sheet's lockout and a
    // restart (a new container starts locked) all drop it.
    if (kIsWeb) {
      WebVault.lock();
      ref.listenManual<bool>(sessionUnlockedProvider, (prev, next) {
        if (!next) WebVault.lock();
      });
    }
    ref.listenManual<bool>(sessionUnlockedProvider, (prev, next) {
      if (next && prev != true) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _shareLinksWhenBack('unlock');
          _tryShortcut();
        });
      }
    });
    ShareLinksStore.revision.addListener(_onShareLinksStoreChanged);
    _router = AppRouter.createRouter(
      '/splash',
      // No unlocked session (a cold start, or a wipe) keeps navigation on
      // the cold-start and PIN routes; the in-place lock overlay keeps
      // the session and covers the screen instead.
      sessionLocked: () => ref.read(sessionAuthProvider) == null,
      hasWallet: () => ref.read(settingsProvider).wallets.isNotEmpty,
      // The shared market's read-only page for a visitor with no wallet
      // (share_guest_screen.dart): the web only.
      guestShareView: () => kIsWeb,
      // The wallet list is still being read from disk at a cold start: a
      // shared link's route waits for it (app_router.dart).
      walletsLoading: () {
        final loaded = ref.read(initialSettingsProvider);
        if (loaded.hasValue || loaded.hasError) return null;
        return ref.read(initialSettingsProvider.future).then<void>((_) {});
      },
      // What the splash classified at this start (null until it has): a
      // PIN screen opened from the address bar goes there first.
      bootState: () => ref.read(storageBootStateProvider),
      // A device with a wallet and a PIN never lands on the first-run
      // screens while locked (an address bar's `/#/start`): splash, then
      // the PIN. The restore-secrets return path sets a new PIN on purpose.
      hasPinMaterial: () => ref.read(authModelProvider).hasPinSet(),
      restoringSecrets: () => ref.read(restoreSecretsReturnProvider) != null,
      extraObservers: [
        syncRouteObserver,
        PosthogObserver(),
        _BreadcrumbObserver(),
        if (connectorEnabled) _connectorPrompt,
      ],
    );
    // A shared market link (services/share_targets.dart): its market opens
    // over the tab shell once a wallet is unlocked and the router is in the
    // shell (after the PIN, after onboarding, or right away).
    _router.routerDelegate.addListener(_openParkedShareTarget);
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      _shortcuts = WalletShortcuts(_tryShortcut)..attach();
      _router.routerDelegate.addListener(_tryShortcut);
      _tryShortcut();
    }
    if (connectorEnabled) {
      listenKutePair(_receivePair);
      _receivePair();
      _pendingReview = takeKuteReview();
      if (takeKuteInbox()) FirebaseService.reviewSignal.value = true;
      listenKuteInbox((open) {
        if (!mounted) return;
        FirebaseService.inboxWake.value++;
        if (open) _requestInbox();
      });
      FirebaseService.reviewSignal.addListener(_openReviewAfterUnlock);
      ConnectedAIs.showing.addListener(_openReviewAfterUnlock);
      ref.listenManual<bool>(appVisibleProvider, (_, visible) {
        if (visible) _openReviewAfterUnlock();
      });
      _router.routerDelegate.addListener(_openReviewAfterUnlock);
    }
    ref.listenManual<bool>(sessionUnlockedProvider, (prev, next) {
      if (next) {
        _openParkedShareTarget();
        _openReviewAfterUnlock();
      }
    });
    // The web's one-time sheets, once an unlocked session is on the tabs:
    // an Apple browser's storage warning for a 12-word wallet
    // (web_storage_warning.dart), else "Open Kute with Face ID" with the
    // passkey wallet's own passkey (web_biometric_offer.dart; never a new
    // passkey, never in the load that created the wallet). One per load.
    if (kIsWeb) {
      _router.routerDelegate.addListener(_offerWebSheets);
      ref.listenManual<bool>(sessionUnlockedProvider, (prev, next) {
        if (next) _offerWebSheets();
      });
    }
    WidgetsBinding.instance.addObserver(this);

    // Phase 4: stamp the user-settings person properties on boot. Read
    // once after the first frame so the settings provider is hydrated;
    // subsequent changes are picked up by the ref.listen in build().
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      try {
        _publishSettingsProps(ref.read(settingsProvider));
      } catch (_) {}
    });
    // The backend policy answer (referred or not) usually lands after the
    // first publish; re-publish when it does (throttled, so an answer that
    // changes nothing sends nothing).
    _capabilities = RuntimeCapabilitiesService.instance
      ..addListener(_onCapabilitiesChanged);
  }

  RuntimeCapabilitiesService? _capabilities;

  void _onCapabilitiesChanged() {
    if (!mounted) return;
    try {
      unawaited(_publishPersonProperties(ref.read(settingsProvider)));
    } catch (_) {}
  }

  /// Push the configuration and segmentation person properties from a
  /// [Settings] snapshot. Called on boot (post-frame) and from the
  /// ref.listen in build() whenever settings change; the segmentation set
  /// is throttled inside [TrackingService.refreshPersonProperties], so a
  /// settings change that touches none of it sends nothing. All values are
  /// coarse enums / counts / booleans — no PII, no amounts.
  void _publishSettingsProps(Settings settings) {
    TrackingService.refreshSettingsProps(
      selectedCurrency: settings.currency,
      btcFormat: settings.btcFormat,
      theme: settings.themeMode,
    );
    unawaited(_publishPersonProperties(settings));
  }

  Future<void> _publishPersonProperties(Settings settings) async {
    if (TrackingService.isDisabled) return;
    final wallets = settings.wallets;
    // Whether a PIN exists is a secure-storage read; a failed read leaves
    // the property untouched rather than guessing.
    bool? pinSet;
    try {
      pinSet = await ref
          .read(authModelProvider)
          .hasPinSet()
          .timeout(const Duration(seconds: 3));
    } catch (_) {}
    if (!mounted) return;
    // Referrer truth is the backend's policy answer for this session; with
    // no snapshot yet the property is left as it was.
    final referred = RuntimeCapabilitiesService.instance.snapshot?.isReferred;
    TrackingService.refreshPersonProperties(
      walletCount: wallets.length,
      hardwareWalletKinds: [
        for (final w in wallets)
          if (w.isHardware) w.walletType,
      ],
      backedUp: wallets.isNotEmpty && !wallets.any(needsWalletBackup),
      hasPasskey: wallets.any((w) => w.isPasskey),
      biometricsEnabled: settings.biometricsEnabled,
      pinSet: pinSet,
      hasReferrer: referred,
    );
  }

  /// Builds the system UI overlay style for the given theme.
  /// On iOS, statusBarBrightness controls status bar icon color.
  /// On Android, statusBarIconBrightness controls status bar icon color.
  /// Both platforms: systemNavigationBarIconBrightness controls nav bar icons.
  static SystemUiOverlayStyle _buildOverlayStyle(bool isDark) {
    return SystemUiOverlayStyle(
      // Status bar
      statusBarColor: Colors.transparent,
      statusBarIconBrightness:
          isDark ? Brightness.light : Brightness.dark, // Android
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light, // iOS
      // Navigation bar — transparent for edge-to-edge
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
      systemNavigationBarIconBrightness:
          isDark ? Brightness.light : Brightness.dark,
    );
  }

  bool _isPaused = false;

  /// Web: the window lost focus but is still on screen, so the sync was
  /// left running (didChangeAppLifecycleState); it stops if the tab is
  /// then hidden.
  bool _syncKeptOnWebBlur = false;

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    // Recompute the status-bar overlay style when the user flips
    // device dark mode while the app is in the foreground — without
    // this, the overlay only updates on the next unrelated rebuild
    // and the status-bar icons read the wrong contrast.
    if (mounted) setState(() {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.resumed:
        _isPaused = false;
        _syncKeptOnWebBlur = false;
        // Privacy cover down the moment we're active again.
        ref.read(appVisibleProvider.notifier).state = true;
        // Revive the live-price sockets: first re-stamp the per-tab
        // pause/resume policy for the visible shell tab, THEN clear the
        // background suspension. Order matters — resumeFromBackground
        // reconnects a feed an `acquire`d sheet still holds even when
        // its owning tab is not the active one, but only once the
        // policy has recorded which tab is on screen.
        applyShellTabLivePolicy(ref, ref.read(activeShellTabProvider));
        resumeShellLiveSockets(ref);
        _handleAppResume();
        _tryShortcut();
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        // `inactive` is ambiguous: the OS sends it both when the user
        // swipes away and when WE put a system biometric sheet on
        // screen. Face ID and the fingerprint prompt resign the app
        // active exactly like the app switcher does, so an unguarded
        // `inactive` threw the privacy cover over the user's own screen
        // for the whole scan, and booked the scan as a background trip
        // on top of that (spurious session events, and with auto-lock
        // set to immediately, a relock the moment the user passed the
        // very authentication being asked for). A prompt we started is
        // not the app leaving; a real departure always follows through
        // to paused/hidden, which still covers and still books.
        final selfPrompt = state == AppLifecycleState.inactive &&
            PrivacyCoverBridge.promptActive.value;
        // Web: `inactive` is the window losing focus (another window or
        // app in front, a click in the address bar) while it is still on
        // screen. Stopping the sync there left a window you are looking
        // at, but not typing in, showing nothing new: a payment arrived
        // and its row never came (founder, 7 December 2026: "it truly
        // does not update"). So a blur keeps the page live and the sync
        // running; a tab that is really hidden (`hidden` / `paused`)
        // still stops both. The pause is still stamped, so auto-lock
        // counts the time away from the window exactly as before.
        final webBlur = kIsWeb && state == AppLifecycleState.inactive;
        if (!selfPrompt) {
          // Privacy cover up on INACTIVE already (not just paused) so
          // the iOS app-switcher snapshot captures the cover, never the
          // balances underneath.
          if (!webBlur) ref.read(appVisibleProvider.notifier).state = false;
          // iOS fires inactive → paused → hidden in succession on
          // background. Only run pause-side cleanup once per cycle —
          // re-stopping a Spark stream that's already torn down has
          // shown up as a backgrounding crash.
          if (!_isPaused) {
            _isPaused = true;
            _handleAppPause();
            if (webBlur) {
              _syncKeptOnWebBlur = true;
            } else {
              BackgroundSyncService().stop();
            }
          } else if (_syncKeptOnWebBlur && !webBlur) {
            // The blurred window is now hidden too.
            _syncKeptOnWebBlur = false;
            BackgroundSyncService().stop();
          }
        }
        // Live-price sockets down only when the app actually leaves the
        // screen (paused/hidden) — NOT on `inactive`, which fires with
        // the app still fully visible (FaceID prompt mid-order, Control
        // Center pull, Android split-screen focus loss). Suspension is
        // unconditional even while an `acquire`d sheet (bet slip /
        // order slip / pro chart) holds the refcount; the resumed
        // branch above re-applies the per-tab policy and lifts the
        // suspension on the way back in. Idempotent, so the
        // paused → hidden double fire is harmless.
        if (state != AppLifecycleState.inactive) {
          pauseShellLiveSockets(ref);
          OrderPollGate.appBackgrounded();
        }
        break;
      case AppLifecycleState.detached:
        BackgroundSyncService().stop();
        break;
    }
  }

  /// Two-tier resume policy (was three-tier). The old middle tier
  /// (30s..5min → pop to /home without re-auth) is gone: it provided
  /// no security (still unlocked) and was the top UX complaint
  /// ("brief backgrounding dumps me on home"). The relock tier no
  /// longer navigates either — it engages the in-place [LockOverlay]
  /// over the live stack, so unlocking resumes the exact screen.
  ///
  ///   * `< autoLockSeconds` (Settings: 0 / 1min / 5min, default
  ///     5min) — stay on whatever screen the user was on; just
  ///     refresh balances.
  ///   * `>= autoLockSeconds` — lock IN PLACE via `appLockedProvider`
  ///     (the LockOverlay, drawn as the Welcome back screen). Cold start
  ///     still locks through splash → open_pin: the unlocked session is
  ///     memory-only.
  /// A tap on an order notification (lib/services/platform/order_activity.dart):
  /// the home's Activity list, under the lock overlay if the app is locked.
  void _openActivityFromNotice() {
    if (!mounted) return;
    _router.go(kHomeActivityLocation);
  }

  void _handleAppResume() {
    // An order still in flight whose background grace expired while the
    // app was away is held again, for the next trip out.
    ref.read(orderActivityBinderProvider).onResumed();
    // NOTE: an earlier version short-circuited on a first-resume flag
    // and never evaluated the elapsed time on the first lifecycle
    // resume — that swallowed every relock decision after the first
    // background trip (the "app never auto-locks" bug). The
    // `_pauseTime != null` gate below already handles the cold-start
    // case (no pause recorded yet), so no extra guard exists.
    final relockAfter =
        Duration(seconds: ref.read(settingsProvider).autoLockSeconds);
    if (_pauseTime != null) {
      final elapsed = DateTime.now().difference(_pauseTime!);
      TrackingService.appForegrounded(sessionGapSeconds: elapsed.inSeconds);
      // New foreground session begins now — anchor for the next
      // `app_session` duration bucket fired on background.
      _foregroundAt = DateTime.now();
      // Android's BiometricPrompt fires inactive→resumed lifecycle events
      // every time it shows. If the user is on /open_pin (or under the
      // LockOverlay) and the prompt appears, we'd see a short-gap
      // "resume" here while the session is still locked. Firing sync in
      // that state builds breezSDKProvider while the session is locked,
      // which throws AND the FutureProvider caches the error — so every
      // sync after the user finally unlocks keeps failing on the cached
      // error and the wallet is stuck on "offline". Gate every
      // sync-firing branch on the lock state. NOTE the overlay lock
      // deliberately KEEPS sessionAuth in memory, so the lock state
      // comes from sessionUnlockedProvider, which also checks the overlay.
      final isLocked = !ref.read(sessionUnlockedProvider);
      // Negative elapsed = wall clock moved backwards while we were in
      // the background (manual change / timezone). We can't trust the
      // gap, so fail CLOSED and lock. Forward jumps only lock earlier,
      // which is safe.
      final clockRolledBack = elapsed.isNegative;
      if (isLocked) {
        // No-op: the re-auth surface (open_pin or LockOverlay) owns the
        // next sync kick via its unlock path.
      } else if (elapsed >= relockAfter || clockRolledBack) {
        // Lock IN PLACE: the LockOverlay covers the live stack and
        // unlocking resumes the exact screen. It is drawn as the same
        // Welcome back screen a cold start uses. Never navigate here:
        // iOS fires resume events for its own dialogs (Bluetooth pairing
        // during a Ledger import, permission prompts), so this can run
        // while a route is mid-transition, and replacing the stack then
        // crashed with a framework assertion.
        ref.read(appLockedProvider.notifier).state = true;
        // Web: a window that was only out of focus kept its sync (see
        // didChangeAppLifecycleState). Locked, it stops, as it always
        // was by now; the unlock starts it again.
        if (kIsWeb) BackgroundSyncService().stop();
      } else {
        // Short gap: stay where the user was. Just refresh.
        // Defer EVERY heavy boot step past the first post-resume
        // frame. `BackgroundSyncService.start()` synchronously kicks
        // the pipelines, and the PushPipeline's first
        // `ref.read(breezSDKProvider.future)` triggers the FFI
        // `crateSdkConnect` handshake — observed at ~1 s on a real
        // device, blocking the calling isolate. Running both the
        // start and the refresh inside `addPostFrameCallback` means
        // the first frame paints from cached data before any of
        // that lands; the user sees their home immediately and any
        // subsequent stutter is invisible against an already-
        // populated UI rather than a frozen-empty one.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          BackgroundSyncService().start(context);
          // ignore: unawaited_futures
          BackgroundSyncService().forceRefreshAll();
          // Dollars: the SDK's cached token figure read again; one with
          // no dollar entry while the ledger holds dollars syncs and
          // polls until it lands (usdBalanceCheckProvider).
          ref.read(usdBalanceCheckProvider).request('resume');
          // A Predictions deposit that landed while the app was away is
          // still USDC.e: convert it now (the account's own guards apply).
          if (ref.exists(polymarketTradingProvider)) {
            unawaited(ref
                .read(polymarketTradingProvider.notifier)
                .wrapIdleUsdcE(trigger: 'resume'));
          }
          // The venues read again after the app was away, so the
          // Portfolio follows them. Nothing moves: venue cash comes home
          // only from Rebalance (no automatic sweeps since 2026-10-15).
          if (ref.exists(venueSweeperProvider)) {
            unawaited(ref.read(venueSweeperProvider.notifier).trigger('resume'));
          }
          // A passkey label whose publish failed on a dead link: sent now
          // if a ceremony this process already primed the identity (no
          // prompt); a no-op otherwise. The unlock path covers the
          // relock branch above.
          unawaited(PasskeyService.retryPendingLabelsAllHomes());
          // Share links claimed while the app was away: ask to pay them.
          _shareLinksWhenBack('resume');
        });
        // A window that only regains focus draws no frame by itself (web:
        // blur then focus), and the callback above would wait for the
        // next unrelated one. Ask for it.
        WidgetsBinding.instance.ensureVisualUpdate();
      }
    }
    _pauseTime = null;
  }

  /// The share-link pass for one "we are back" moment (see the listener
  /// in initState and the resume branch). Never while locked: the unlock
  /// is its own trigger.
  void _shareLinksWhenBack(String trigger) {
    if (!ref.read(sessionUnlockedProvider)) return;
    BuildContext? rootContext() => AppRouter.rootNavigatorKey.currentContext;
    if (ShareLinkClaims.openParkedClaim(rootContext())) return;
    unawaited(ShareLinkClaims.check(
      read: ref.read,
      contextOf: rootContext,
      trigger: trigger,
    ));
  }

  void _openParkedShareTarget() {
    if (!mounted || !ShareTargets.hasParked) return;
    if (!ref.read(sessionUnlockedProvider)) return;
    if (ref.read(settingsProvider).wallets.isEmpty) return;
    final String path;
    try {
      path = _router.routerDelegate.currentConfiguration.uri.path;
    } catch (_) {
      return;
    }
    if (!AppRouter.isShellPath(path)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ShareTargetOpener.openParked(AppRouter.rootNavigatorKey.currentContext);
      }
    });
  }

  /// Once per page load on the web, one sheet: on the old address once
  /// Kute Money has moved (web_address.dart's switch), the moved notice
  /// (web_moved_notice.dart) first; else an Apple browser's warning
  /// that it can erase a 12-word wallet (web_storage_warning.dart) first,
  /// else the offer to unlock with the browser's biometrics next time
  /// (web_biometric_offer.dart; it waits for the next load when the
  /// warning was shown). An unlocked session with a wallet, on the tabs
  /// with nothing over them, and no shared market waiting to open first.
  void _offerWebSheets() {
    if (!mounted) return;
    WalletConfig? active() => ref.read(settingsProvider).activeWallet;
    List<WalletConfig> wallets() => ref.read(settingsProvider).wallets;
    if (!WebMovedNotice.mayBeDue(wallets()) &&
        WebStorageWarning.kindFor(active()) == null &&
        !WebBiometricOffer.due) {
      return;
    }
    if (!ref.read(sessionUnlockedProvider)) return;
    if (ref.read(settingsProvider).wallets.isEmpty) return;
    if (ShareTargets.hasParked) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !ref.read(sessionUnlockedProvider)) return;
      final String path;
      try {
        path = _router.routerDelegate.currentConfiguration.uri.path;
      } catch (_) {
        return;
      }
      if (!AppRouter.isShellPath(path)) return;
      final navigator = AppRouter.rootNavigatorKey.currentState;
      // A sheet or a page over the tabs: not now, the next route change
      // asks again.
      if (navigator == null || navigator.canPop()) return;
      final wallet = active();
      final sheetContext = navigator.context;
      unawaited(() async {
        if (WebMovedNotice.mayBeDue(wallets()) &&
            await WebMovedNotice.showIfDue(sheetContext, wallets(),
                active: wallet)) {
          return;
        }
        if (!sheetContext.mounted) return;
        if (WebStorageWarning.kindFor(wallet) != null) {
          await WebStorageWarning.showIfDue(sheetContext, wallet);
          return;
        }
        await WebBiometricOffer.showIfDue(sheetContext);
      }());
    });
  }

  WalletShortcuts? _shortcuts;

  void _tryShortcut() {
    final shortcuts = _shortcuts;
    if (shortcuts == null || !mounted) return;
    bool canOpen() =>
        mounted &&
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
        ref.read(sessionUnlockedProvider) &&
        ref.read(appVisibleProvider) &&
        AppRouter.isShellPath(
            _router.routerDelegate.currentConfiguration.uri.path) &&
        AppRouter.rootNavigatorKey.currentState?.canPop() == false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(shortcuts.take(canOpen, _router.go));
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  String? _pendingPair;
  String? _pendingReview;

  bool get _hasConnectorRequest =>
      _pendingPair != null ||
      _pendingReview != null ||
      FirebaseService.reviewSignal.value;

  // A deliberate tap may open the inbox over a pushed wallet page. External
  // signals wait for a safe route and never interrupt an existing flow.
  void _openInboxFromTap() {
    final navigator = AppRouter.rootNavigatorKey.currentState;
    if (mounted &&
        navigator != null &&
        ref.read(sessionUnlockedProvider) &&
        ref.read(appVisibleProvider)) {
      unawaited(ConnectedAIs.open(navigator.context));
    }
  }

  void _requestInbox() {
    FirebaseService.reviewSignal.value = true;
    _openReviewAfterUnlock();
  }

  void _receivePair() {
    if (!mounted || _pendingPair != null) return;
    _pendingPair = takeKutePair(ConnectorApi.publicEndpoint);
    if (_pendingPair == null) return;
    // The initial handoff can arrive during initState. Keep the provider
    // write out of build and the actual code out of the PIN screen.
    scheduleMicrotask(() {
      if (!mounted || _pendingPair == null) return;
      ref.read(connectorPairPendingProvider.notifier).state = true;
      _openReviewAfterUnlock();
    });
  }

  late final _connectorPrompt = ConnectorPrompt(
    pending: () => mounted && _hasConnectorRequest,
    ready: () {
      final path = _router.routerDelegate.currentConfiguration.uri.path;
      return (AppRouter.isShellPath(path) || path == '/settings') &&
          ref.read(sessionUnlockedProvider) &&
          ref.read(appVisibleProvider) &&
          !ConnectedAIs.showing.value;
    },
    open: (context) {
      final pair = _pendingPair;
      final review = _pendingReview;
      _pendingPair = null;
      _pendingReview = null;
      if (pair != null) {
        ref.read(connectorPairPendingProvider.notifier).state = false;
      }
      FirebaseService.reviewSignal.value = false;
      unawaited(ConnectedAIs.open(context, pair: pair, review: review));
    },
  );

  void _openReviewAfterUnlock() {
    if (connectorEnabled) _connectorPrompt.schedule();
  }

  void _onShareLinksStoreChanged() {
    _openParkedShareTarget();
    if (!mounted || ShareLinksStore.parkedClaimId == null) return;
    if (!ref.read(sessionUnlockedProvider)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ShareLinkClaims.openParkedClaim(
            AppRouter.rootNavigatorKey.currentContext);
      }
    });
  }

  void _handleAppPause() {
    _pauseTime ??= DateTime.now();
    TrackingService.appBackgrounded();
    // Emit the coarse length of the foreground session we're leaving.
    TrackingService.appSession(
      durationSeconds: DateTime.now().difference(_foregroundAt).inSeconds,
    );
  }

  @override
  void dispose() {
    _capabilities?.removeListener(_onCapabilitiesChanged);
    ShareLinksStore.revision.removeListener(_onShareLinksStoreChanged);
    _router.routerDelegate.removeListener(_openParkedShareTarget);
    if (_shortcuts != null) {
      _router.routerDelegate.removeListener(_tryShortcut);
      _shortcuts?.detach();
    }
    if (connectorEnabled) {
      listenKutePair(null);
      listenKuteInbox(null);
      FirebaseService.reviewSignal.removeListener(_openReviewAfterUnlock);
      ConnectedAIs.showing.removeListener(_openReviewAfterUnlock);
      _router.routerDelegate.removeListener(_openReviewAfterUnlock);
    }
    _router.routerDelegate.removeListener(_offerWebSheets);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// The window in logical pixels, followed as it is resized (the View's
  /// own MediaQuery; the view's metrics before one exists).
  static Size _windowSize(BuildContext context) {
    final size = MediaQuery.maybeSizeOf(context);
    if (size != null) return size;
    final view = View.of(context);
    return view.physicalSize / view.devicePixelRatio;
  }

  @override
  Widget build(BuildContext context) {
    // Resume only local, previously approved automatic reads after unlock.
    if (connectorEnabled) ref.watch(connectorUpdatesProvider.notifier);
    final language = ref.watch(settingsProvider).language;
    final themeMode = ref.watch(settingsProvider).themeMode;

    // Persist the user's foregrounded spending card (BTC vs USDC)
    // every time it changes — picking USDC and re-opening the app
    // should keep USDC on top.
    ref.listen<WalletCardType>(selectedWalletCardProvider, (prev, next) {
      if (prev == next) return;
      unawaited(persistSelectedWalletCard(next));
      // Central capture of the BTC vs USDC card-selection gateway —
      // fires wherever the front card flips (deck bring-to-front,
      // account-switcher pool pick, etc.) so the USDC home-action
      // funnel (card pick -> Receive/Deposit) is observable. The
      // StackedWalletDeck's `_bringToFront` was the documented call
      // site but is currently unwired, so emitting from the provider
      // flip is the single place that actually fires. Categorical
      // card_type only — no amount, no wallet id.
      TrackingService.homeWalletCardSelected(next.name);
    });

    // Phase 4: re-publish configuration person properties whenever any
    // tracked setting changes. Fires from a change callback (not the
    // build body), so it never emits on a plain rebuild.
    ref.listen(settingsProvider, (prev, next) {
      if (prev == next) return;
      _publishSettingsProps(next);
    });

    // `themeMode` is now tri-state: 'system' (default) / 'dark' / 'light'.
    // When 'system', mirror the device's current brightness for the
    // status-bar overlay style so the bar contrasts correctly out of
    // the gate; Flutter swaps the MaterialApp theme on system change
    // automatically because we pass `ThemeMode.system`.
    final platformBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final bool isDark = themeMode == 'dark' ||
        (themeMode == 'system' && platformBrightness == Brightness.dark);
    final ThemeMode resolvedThemeMode = switch (themeMode) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
    final overlayStyle = _buildOverlayStyle(isDark);
    SystemChrome.setSystemUIOverlayStyle(overlayStyle);
    // The native iOS app-switcher cover paints itself, outside any
    // Flutter frame, so it has to be told which Kute it is covering.
    // Only crosses the channel when the resolved mode changes.
    PrivacyCoverBridge.syncTheme(isDark: isDark);

    return Directionality(
      textDirection: TextDirection.ltr,
      // PostHogWidget enables tap autocapture across the whole tree.
      // Session replay stays OFF (set both in the Dart PostHogConfig
      // and in the Android / iOS manifest meta-data); sensitive
      // surfaces are further wrapped in `PostHogMaskWidget` so even
      // a future replay-on toggle never records seed/signer state.
      child: PostHogWidget(
        child: ScreenUtilInit(
          // A phone scales the 430 x 932 design to its screen; a tablet or
          // a desktop window draws it at its own size (kute_layout.dart,
          // SCALING).
          designSize: KuteLayout.designSizeFor(_windowSize(context)),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              routerConfig: _router,
              locale: Locale(language),
              themeMode: resolvedThemeMode,
              // The light/dark switch lerps the theme on the settle, never
              // a spring (KuteMotion.textCurve: a lerp past 1 drives a
              // shadow's blur negative).
              themeAnimationCurve: KuteMotion.textCurve,
              theme: buildLightTheme(),
              darkTheme: buildDarkTheme(),
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: (context, child) {
                // The language the app actually resolved (not the device's):
                // the `app_language` super property. Deduped inside.
                TrackingService.setAppLanguage(
                    Localizations.localeOf(context).languageCode);
                return WebEdgeColors(
                  // Web: Safari's bars in the app's edge colours
                  // (web_edge_colors.dart); nothing on the phones.
                  child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: AnnotatedRegion<SystemUiOverlayStyle>(
                    value: overlayStyle,
                    child: MediaQuery(
                      // Web: the page's safe-area insets as padding, which
                      // Flutter web leaves at zero (web_safe_area.dart).
                      data: (kIsWeb
                              ? withWebSafeArea(MediaQuery.of(context))
                              : MediaQuery.of(context))
                          .copyWith(
                        textScaler: const TextScaler.linear(1.0),
                      ),
                      child: Stack(
                        children: [
                          // The pages' vertical scroll reaches the bar
                          // (kute_bar_context.dart, kuteBarScroll).
                          NotificationListener<ScrollNotification>(
                            onNotification: kuteBarScroll.report,
                            child: child!,
                          ),
                          // Picture-in-picture livestream — persists across
                          // routes so the user can watch while betting.
                          const FloatingStreamPlayer(),
                          // The context-aware Sal bar over every pushed
                          // page and sheet (kute_shell_bar.dart).
                          const KuteShellBar(),
                          // Standing orders: resumed on start and unlock,
                          // their results said by Sal
                          // (standing_orders_shell.dart). Draws nothing.
                          const StandingOrdersShell(),
                          if (connectorEnabled)
                            ConnectorInboxAlert(openInbox: _openInboxFromTap),
                          // In-place app lock: covers the live navigation
                          // stack when the background gap exceeded the
                          // auto-lock grace; unlocking dismisses it in
                          // place so the user resumes the exact screen
                          // (replaces the old go('/splash') relock that
                          // reset navigation to home).
                          const LockOverlay(),
                          // Topmost: opaque privacy cover while the app is
                          // inactive/backgrounded so the OS app switcher
                          // never snapshots balances.
                          const PrivacyCover(),
                        ],
                      ),
                    ),
                  ),
                ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
