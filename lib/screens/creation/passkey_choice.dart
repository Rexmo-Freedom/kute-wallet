import 'package:kute/platform/storage_persist.dart';
import 'package:kute/screens/share/share_wallet_gate.dart';
import 'package:kute/services/share_targets.dart';
import 'package:kute/services/evm_derivation_policy.dart';
import 'package:kute/models/evm_derivation_version.dart';
import 'dart:async';
import 'dart:math';

import 'package:breez_sdk_spark_flutter/breez_sdk_spark.dart' show Wallet;
import 'package:flutter/foundation.dart'
    show
        kDebugMode,
        kIsWeb,
        visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:kute/services/secure/recovery_check.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/models/breez/sdk_instance.dart';
import 'package:kute/models/settings_model.dart';
import 'package:kute/providers/auth_provider.dart';
import 'package:kute/services/passkey_prf_service.dart';
import 'package:kute/providers/bitcoin_config_provider.dart';
import 'package:kute/providers/breez_config_provider.dart';
import 'package:kute/providers/polymarket_trading_provider.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/creation/passkey_found_offer.dart';
import 'package:kute/screens/creation/passkey_prf_unsupported_sheet.dart';
import 'package:kute/screens/creation/set_pin.dart'
    show recoveryModeProvider, trackOnboardingStep;
import 'package:kute/screens/shared/custom_alert_dialog.dart';
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/kute_back_button.dart';
import 'package:kute/screens/shared/message_display.dart';
import 'package:kute/screens/shared/receive_surface.dart' show ReceiveCaption;
import 'package:kute/helpers/user_error_copy.dart';
import 'package:kute/helpers/passkey_account_name.dart';
import 'package:kute/services/passkey_service.dart';
import 'package:local_auth/local_auth.dart';
import 'package:kute/models/affiliate_model.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/services/wallet_identity_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/platform/platform_caps.dart';
import 'package:kute/platform/webauthn_immediate.dart';
import 'package:kute/screens/shared/custom_button.dart';

/// Post-PIN screen presented when the user is creating a NEW wallet
/// (not when restoring from seed). Toggle defaults ON when the
/// device supports WebAuthn PRF — in which case the user gets a
/// passkey wallet (biometric-gated, nothing to write down, syncs via
/// iCloud Keychain / Google Password Manager). Toggle OFF, or
/// passkey unsupported → standard BIP39 wallet with manual backup.
///
/// This screen OWNS wallet creation now. Earlier the work happened
/// in `confirm_pin.dart` and this screen just toggled a backup flag;
/// to let the user pick BEFORE we commit to either storage class we
/// moved the work here.
///
/// Route param `extra` is a `String` — the next path after the wallet
/// is committed (typically `/beta_survey` for fresh installs).
///
/// WE FOUND YOUR WALLET (founder, 1 December 2026): on a device or browser
/// that knows no Kute credential yet, the first ceremony is a DISCOVERY
/// ([PasskeyWalletCreation] `discoverFirst`). A passkey that already holds
/// wallets is offered before anything is created
/// (passkey_found_offer.dart): Restore goes to the existing restore with
/// the discovery in hand, "Create a new wallet" derives a new label on
/// that same passkey, pinned to its credential, and a dismissed offer
/// creates nothing. Asked once per run of the app.
class PasskeyChoice extends ConsumerStatefulWidget {
  final String nextRoute;

  /// Test seams: the OS ceremonies and side effects behind passkey
  /// creation, and the biometrics probe. Production leaves both null.
  @visibleForTesting
  final PasskeyCeremonies? ceremonies;
  @visibleForTesting
  final LocalAuthentication? localAuth;

  const PasskeyChoice({
    super.key,
    required this.nextRoute,
    this.ceremonies,
    this.localAuth,
  });

  @override
  ConsumerState<PasskeyChoice> createState() => _PasskeyChoiceState();
}

class _PasskeyChoiceState extends ConsumerState<PasskeyChoice> {
  /// Live toggle state. Defaults ON when the device reports biometric
  /// capability. Locked OFF (and disabled) on devices that can't —
  /// simulators without Face ID enrolled, hardware without a passcode
  /// set, etc.
  bool _useBiometrics = true;
  bool _isProcessing = false;

  /// Default wallet label. Kept as the literal every other creation path
  /// uses ('Spending Wallet', English on purpose — persisted wallet names
  /// never vary by locale) so an untouched field behaves exactly like
  /// the pre-label flow.
  static const String _defaultLabel = 'Spending Wallet';

  /// User-editable wallet label. Doubles as the passkey display name in
  /// the OS sheet (create flow) and the in-app wallet name, so the two
  /// always match. Continue is disabled while it is blank.
  final TextEditingController _labelController =
      TextEditingController(text: _defaultLabel);

  /// `true` once we've confirmed the device supports biometrics.
  /// `false` once we've confirmed it doesn't. `null` while probing.
  bool? _biometricsAvailable;

  /// Which unlock method the device reports, for the one term the screen
  /// uses (Face ID, Touch ID, fingerprint or face unlock).
  bool _hasFace = false;
  bool _hasFingerprint = false;

  /// The wallet name field is folded into a quiet row until Rename.
  bool _renaming = false;

  /// Web, no Kute passkey remembered in this browser: "I already have a
  /// wallet" under the footer (see [_probeBiometrics]).
  bool _haveWalletLink = false;

  /// "I already have a wallet": the Log in path, from here (the PIN is
  /// already set on this screen, so it opens the restore screen directly).
  void _goLogIn() {
    if (_isProcessing) return;
    PasskeyFoundHandoff.clear();
    TrackingService.onboardingCtaTapped('already_have_wallet');
    ref.read(recoveryModeProvider.notifier).state = true;
    context.push('/recover_wallet');
  }

  /// The Kute passkey this screen's new wallet goes on, from a "We found
  /// your wallet" offer: handed over by the start screen's offer (taken
  /// once, on entry; any other route into this screen finds nothing and
  /// drops what is there), or kept here after a web discovery found a
  /// passkey with no wallet, so a retry never repeats the discovery.
  FoundPasskeyCredential? _foundPasskey;

  /// ONE LABEL PER VISIT (founder, 1 December 2026: "did we just create 3
  /// labels because of that?"). The creation time and wallet id of this
  /// visit's first passkey attempt: every retry on this screen (after a
  /// cancelled or failed sheet, the "no passkey found" offer, a password
  /// manager without PRF, "Create a new wallet" on a found passkey) reuses
  /// them, so with the same name it derives the SAME label and wallet id
  /// and never mints a second label. A later visit is a new State: a fresh
  /// label, as always. Cleared once a wallet is created.
  int? _attemptCreatedAtMs;
  String? _attemptWalletId;

  @override
  void initState() {
    super.initState();
    // Re-render on every edit so the Continue CTA enables/disables live
    // with the trimmed-empty check.
    _labelController.addListener(() {
      if (mounted) setState(() {});
    });
    trackOnboardingStep('wallet_type', path: 'create');
    final handed = PasskeyFoundHandoff.takeCreate(
        walletCount: ref.read(settingsProvider).wallets.length);
    if (handed != null && handed.home == PasskeyHomes.newWalletHome) {
      _foundPasskey = FoundPasskeyCredential(handed.credentialId);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      TrackingService.screenView('passkey_choice');
      _probeBiometrics();
    });
  }

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  /// Trimmed label the user typed (may be empty; Continue guards that).
  String get _walletLabel => _labelController.text.trim();

  Future<void> _probeBiometrics() async {
    final auth = widget.localAuth ?? LocalAuthentication();
    bool available = false;
    var hasFace = false;
    var hasFingerprint = false;
    // Web: why the passkey option is off (a code, nothing else).
    String? webReason;
    try {
      if (PlatformCaps.isWeb) {
        // Web: a new passkey wallet lives on Kute Money's RP only, so it
        // is offered only on a page host on PasskeyHomes.webPasskeyHosts
        // (hosts under kutemoney.com; never on localhost, the old
        // app.kutewallet.com or any other host: `not_kute_host`, the
        // 12-word wallet as for a browser without passkeys); and only when
        // the browser can produce the PRF output. No local_auth on web.
        final blocked = await PasskeyHomes.webPasskeyBlockReason();
        if (blocked != null) {
          webReason = blocked;
        } else {
          final check = await PasskeyService.kuteMoney.availability();
          available = check.available;
          webReason = check.reason;
        }
      } else {
        if (!PlatformCaps.hasBiometrics) throw UnsupportedError('local_auth');
        final supported = await auth.isDeviceSupported();
        final canCheck = await auth.canCheckBiometrics;
        available = supported && canCheck;
        final types = await auth.getAvailableBiometrics();
        hasFace = types.contains(BiometricType.face);
        hasFingerprint = types.contains(BiometricType.fingerprint);
      }
    } catch (e) {
      if (PlatformCaps.isWeb) webReason = 'error_${e.runtimeType}';
    }
    // Web: a browser that remembers no Kute passkey shows the way in for
    // someone who already has a wallet ("I already have a wallet"), since
    // Create account there may create a passkey without asking first.
    var haveWalletLink = false;
    if (PlatformCaps.isWeb && available) {
      try {
        haveWalletLink =
            !await _ceremonies.hasKnownCredentialOn(PasskeyHomes.newWalletHome);
      } catch (_) {}
    }
    if (!mounted) return;
    setState(() {
      _biometricsAvailable = available;
      _hasFace = hasFace;
      _hasFingerprint = hasFingerprint;
      _haveWalletLink = haveWalletLink;
      if (!available) _useBiometrics = false;
    });
    if (!available) {
      TrackingService.track('passkey_unsupported_device',
          params: PlatformCaps.isWeb ? {'reason': webReason ?? 'unknown'} : null);
    }
  }

  Future<void> _continue() async {
    if (_isProcessing || _walletLabel.isEmpty) return;
    setState(() => _isProcessing = true);

    // PRIVACY: emit only THAT the label was customized (plus its length
    // and which path it applies to) — never the label text itself.
    if (_walletLabel != _defaultLabel) {
      TrackingService.track('passkey_label_customized', params: {
        'length': _walletLabel.length,
        'biometrics': _useBiometrics,
      });
    }

    try {
      if (_useBiometrics) {
        final created = await _attemptPasskey(skipSignIn: false);
        // Cancelled: nothing was created and the screen already reset.
        if (!created) return;
      } else {
        await _createBip39Wallet();
        TrackingService.track('passkey_choice_bip_selected');
      }
    } catch (e, st) {
      if (!mounted) return;
      // The user reads one plain sentence. Which step failed
      // (setMnemonic / addWallet / PRF / session-PIN) goes to the console
      // in debug builds and to tracking as a coarse type, never to the
      // screen.
      if (kDebugMode) {
        // ignore: avoid_print
        print('passkey_choice _continue failed: $e\n$st');
      }
      TrackingService.walletAddFailed(reason: e.runtimeType.toString());
      if (ShareTargets.arrivedThroughShare &&
          widget.nextRoute == kShareOnboardingNext) {
        TrackingService.track('quick_wallet_failed', params: {
          'entry_source': 'share_link',
          'error_category': TrackingService.errorCategory(e),
          'stage': _useBiometrics ? 'passkey' : 'phrase',
          ...TrackingService.shareArrivalParams(),
        });
      }
      TrackingService.recordHandled(TrackingService.errorCategory(e), e, st,
          flow: 'onboarding', stage: 'wallet_create');
      showMessageSnackBar(
        context: context,
        message: userErrorCopy(context, e,
            fallback: context.l10n.errorCopyCreateWallet),
        error: true,
      );
      setState(() => _isProcessing = false);
      return;
    }

    if (!mounted) return;
    final shareArrival = ShareTargets.arrivedThroughShare &&
        widget.nextRoute == kShareOnboardingNext;
    // Don't re-resolve the BDK config for a passkey wallet: it uses Breez
    // Spark on-chain (no BDK), and resolving bitcoinConfig for it runs
    // PasskeyService.getWallet() → an OS biometric ceremony mid-navigation
    // that white-screened the post-create route. (BIP39 fallback wallets
    // still need the refresh.)
    final activeIsPasskey =
        ref.read(settingsProvider).activeWallet?.isPasskey ?? false;
    if (!activeIsPasskey) ref.invalidate(bitcoinConfigProvider);
    if (shareArrival) {
      _finishShareArrival(passkey: activeIsPasskey);
      return;
    }
    context.go(widget.nextRoute);
  }

  /// A share arrival's wallet exists (share_wallet_gate.dart): onboarding
  /// ends here (no survey, no code screens), the browser is asked to keep
  /// the site's storage, and the person goes back to the shared market. A
  /// 12-word wallet shows its words first and may not receive before they
  /// are backed up (founder decision 4).
  void _finishShareArrival({required bool passkey}) {
    TrackingService.track('quick_wallet_completed', params: {
      'entry_source': 'share_link',
      'method': passkey ? 'passkey' : 'phrase',
      if (ShareWalletGate.elapsedMs != null)
        'duration_ms': ShareWalletGate.elapsedMs!,
      ...TrackingService.shareArrivalParams(),
    });
    TrackingService.onboardingCompletedOnce();
    TrackingService.clearFlowContext('onboarding');
    unawaited(requestPersistentStorage().then((granted) {
      TrackingService.track('storage_persist_requested',
          params: {'granted': granted, 'entry_source': 'share_link'});
    }).catchError((Object _) {}));
    final walletId = ref.read(settingsProvider).activeWallet?.id;
    context.go(kShareOnboardingNext);
    if (!passkey && walletId != null) {
      ShareQuickWallets.mark(walletId);
      unawaited(GoRouter.of(context).push('/backup_wallet', extra: walletId));
    }
  }

  /// Production: Kute Money's RP first, Breez's as the platform-refusal
  /// fallback (see [PasskeyWalletCreation]). Injected ceremonies without a
  /// [PasskeyCeremonies.kute] run the Breez home alone.
  PasskeyCeremonies get _ceremonies =>
      widget.ceremonies ??
      const PasskeyCeremonies(kute: PasskeyHomeCeremonies());

  /// One passkey creation attempt, cancel handling included. Returns true
  /// when a wallet was created (passkey or, after a non-cancel failure,
  /// the recovery-phrase fallback) and false when the user cancelled and
  /// nothing was created (the screen is already reset for a retry).
  ///
  /// A cancel on the SIGN-IN sheet on a device that knows no passkey is
  /// not the end: the user is offered a fresh passkey (still minted with
  /// `excludeCredentials`), and accepting re-runs the attempt straight
  /// into the create sheet. A cancel on the CREATE sheet stops here.
  Future<bool> _attemptPasskey(
      {required bool skipSignIn, FoundPasskeyCredential? onFound}) async {
    try {
      final result =
          await _createPasskeyWallet(skipSignIn: skipSignIn, onFound: onFound);
      TrackingService.track('passkey_choice_passkey_selected',
          params: result.analyticsParams);
      return true;
    } on PasskeySheetCancelled catch (e) {
      // User backed out of an OS passkey sheet → create NOTHING.
      // Previously every error (cancel included) silently fell back
      // to a BIP39 wallet, so cancelling still produced a wallet
      // (and the spinner hung). Stop here: reset and let the user
      // retry or flip the toggle off themselves.
      TrackingService.track('passkey_choice_cancelled', params: {
        'sheet': e.sheet.analyticsValue,
        'elapsed_ms': e.elapsedMs,
        'passkey_home': e.home.analyticsValue,
      });
      // Never after a passkey answered (the found offer's pinned sign-in):
      // a new passkey would sit beside the one the person has.
      if (e.sheet == PasskeySheet.signIn &&
          !e.passkeyFound &&
          onFound == null &&
          !await _ceremonies.hasKnownCredentialOn(e.home)) {
        if (!mounted) return false;
        final accepted = await _offerCreateNewPasskey();
        TrackingService.track('passkey_choice_create_new_offered',
            params: {'accepted': accepted});
        if (accepted) return _attemptPasskey(skipSignIn: true);
      }
      if (mounted) {
        setState(() => _isProcessing = false);
        showMessageSnackBar(
          context: context,
          message: context.l10n.passkeyChoiceCancelled,
          error: false,
          info: true,
        );
      }
      return false;
    } on PasskeyWalletsFound catch (e) {
      // The discovery found wallets on the passkey: nothing was created.
      // Offer them first.
      return _offerFoundWallets(e.discovery);
    } on PasskeyFoundEmpty catch (e) {
      // Web: a passkey with no wallet answered. The next WebAuthn call
      // needs its own tap (Safari), so ask first.
      return _confirmCreateOnFound(e.discovery);
    } on PasskeyDiscoveryFailed catch (e) {
      // The discovery could not finish (most likely the relays that list
      // the wallets could not be reached). Nothing was created, minted or
      // saved, and no recovery-phrase wallet is made in its place: say so
      // and let the person try again.
      TrackingService.track('passkey_found_discovery_failed', params: {
        'error_category': TrackingService.errorCategory(e.cause),
      });
      if (mounted) {
        setState(() => _isProcessing = false);
        showMessageSnackBar(
          context: context,
          message: context.l10n.errorCopyOffline,
          error: true,
        );
      }
      return false;
    } on PasskeyPrfUnsupported catch (e) {
      // The password manager the user picked made (or found) a passkey
      // but returned no PRF key, so no wallet can come from it. Nothing
      // was saved: no wallet record, no label, no credential pin, no
      // seed. Say so plainly and let the user choose the way forward,
      // instead of silently falling back to recovery words.
      return _handlePrfUnsupported(e, onFound: onFound);
    } on PasskeyStepFailed catch (e) {
      // Genuine failure / platform unsupported (no PRF, no native
      // handler, broken RP association). Don't trap the user: fall
      // back to BIP39 and tell them via a snackbar. The typed mint
      // gate inside PasskeyWalletCreation already ran, so a failure
      // lands here as a recovery-phrase wallet, never as a second
      // minted credential on the shared RP.
      TrackingService.track('passkey_choice_fallback_bip', params: {
        'stage': e.stage,
        'error_category': TrackingService.errorCategory(e.cause),
      });
      await _createBip39Wallet();
      if (mounted) {
        showMessageSnackBar(
          context: context,
          message:
              context.l10n.passkeyChoiceFallbackWords(_methodName(context)),
          error: false,
          info: true,
        );
      }
      return true;
    }
  }

  /// "We found your wallet(s)" (passkey_found_offer.dart), from the
  /// discovery Create account ran first. Restore hands the chosen wallet,
  /// with the discovery, to the existing restore screen; "Create a new
  /// wallet" re-runs the creation as a new label on the SAME passkey,
  /// pinned to the discovered credential (never a new passkey); a
  /// dismissed sheet creates nothing and resets the screen.
  Future<bool> _offerFoundWallets(PasskeyDiscovery discovery) async {
    if (!mounted) return false;
    PasskeyFoundHandoff.markChecked(discovery.home);
    final choice = await showPasskeyFoundOffer(
      context,
      wallets: FoundPasskeyWallet.fromDiscovery(discovery),
      surface: PasskeyFoundSurface.create,
      methodName: _methodName(context),
    );
    if (!mounted) return false;
    switch (choice.action) {
      case PasskeyFoundAction.restore:
        PasskeyFoundHandoff.holdRestore(choice.wallet!,
            walletCount: ref.read(settingsProvider).wallets.length);
        ref.read(recoveryModeProvider.notifier).state = true;
        context.go('/recover_wallet');
        return false;
      case PasskeyFoundAction.createNew:
        // On the Kute Money passkey the discovery found (the offer's list
        // may also hold older wallets of other homes; a new one never goes
        // there).
        return _attemptPasskey(
            skipSignIn: false,
            onFound: FoundPasskeyCredential(
                choice.wallet?.credentialId ?? discovery.credentialId));
      case PasskeyFoundAction.dismissed:
      case PasskeyFoundAction.findOtherHome: // never closes the sheet
        setState(() => _isProcessing = false);
        return false;
    }
  }

  /// Web: the discovery found a passkey that holds no wallet. Deriving the
  /// new wallet on it is a second WebAuthn call, which Safari may refuse
  /// without a fresh tap, so one small confirmation gives it that tap. The
  /// passkey is kept on this screen, so a retry signs in on it directly
  /// and never repeats the discovery. Cancel creates nothing.
  Future<bool> _confirmCreateOnFound(PasskeyDiscovery discovery) async {
    PasskeyFoundHandoff.markOffered();
    _foundPasskey = FoundPasskeyCredential(discovery.credentialId);
    if (!mounted) return false;
    final l10n = context.l10n;
    var accepted = false;
    await showCustomAlertDialog(
      context: context,
      title: l10n.passkeyReadyTitle,
      content: l10n.passkeyReadyBody(_methodName(context)),
      buttons: [
        CustomAlertAction(
          text: l10n.continueLabel,
          onPressed: () {
            accepted = true;
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
        CustomAlertAction.secondary(
          text: l10n.cancel,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
        ),
      ],
    );
    if (!mounted) return false;
    if (accepted) {
      return _attemptPasskey(skipSignIn: false, onFound: _foundPasskey);
    }
    setState(() => _isProcessing = false);
    return false;
  }

  /// "No passkey found" → Create a new passkey / Cancel. Resolves to
  /// whether the user chose to create one.
  Future<bool> _offerCreateNewPasskey() async {
    final l10n = context.l10n;
    var accepted = false;
    await showCustomAlertDialog(
      context: context,
      title: l10n.passkeyCreateNewTitle,
      content: l10n.passkeyCreateNewBody(_methodName(context)),
      buttons: [
        CustomAlertAction(
          text: l10n.passkeyCreateNewAction,
          onPressed: () {
            accepted = true;
            Navigator.of(context, rootNavigator: true).pop();
          },
        ),
        CustomAlertAction.secondary(
          text: l10n.cancel,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
        ),
      ],
    );
    return accepted;
  }

  /// The sheet for a password manager without the PRF key, then what the
  /// user chose. Re-runs re-run the ceremony that failed: a failed CREATE
  /// sheet goes straight back to the create sheet (signing in first would
  /// now just find the passkey that manager made), and a failed SIGN-IN
  /// signs in again, so the user's own Passwords passkey can answer and
  /// no second credential is minted beside it. A dismissed sheet creates
  /// nothing and resets the screen.
  Future<bool> _handlePrfUnsupported(PasskeyPrfUnsupported e,
      {FoundPasskeyCredential? onFound}) async {
    if (!mounted) return false;
    final action = await showPasskeyPrfUnsupportedSheet(
      context,
      variant: PasskeyPrfSheetVariant.create,
      stage: e.sheet.analyticsValue,
    );
    if (!mounted) return false;
    final skipSignIn = e.sheet == PasskeySheet.create;
    switch (action) {
      case PasskeyPrfSheetAction.useDefaultManager:
      case PasskeyPrfSheetAction.tryAgain:
        return _attemptPasskey(skipSignIn: skipSignIn, onFound: onFound);
      case PasskeyPrfSheetAction.usePhrase:
        // The existing recovery-phrase wallet: 12 words, shown once by
        // the backup flow, exactly as with the passkey switch off.
        await _createBip39Wallet();
        return true;
      case PasskeyPrfSheetAction.restoreWithPhrase:
      case null:
        setState(() => _isProcessing = false);
        return false;
    }
  }

  /// Runs the passkey ceremonies and saves the wallet (see
  /// [PasskeyWalletCreation] for the step order), then schedules the
  /// post-save work that is not part of creation: the recovery check
  /// record and the Polymarket provisioning.
  Future<PasskeyCreationResult> _createPasskeyWallet(
      {required bool skipSignIn, FoundPasskeyCredential? onFound}) async {
    // Every wallet gets a UNIQUE label (`<name> · <epochMs>`), so creating
    // a wallet ALWAYS produces a fresh seed — deleting and recreating
    // never reuses an old wallet. The timestamp also encodes the creation
    // date the recover picker renders (displayNameForLabel strips it).
    // A retry in this visit reuses the first attempt's time and id
    // ([_attemptCreatedAtMs]): same name, same label, same wallet.
    final createdAtMs =
        _attemptCreatedAtMs ??= DateTime.now().millisecondsSinceEpoch;
    final walletId =
        _attemptWalletId ??= '$createdAtMs-${Random().nextInt(1000)}';
    final label = standardEvmPasskeyLabel(PasskeyService.newWalletLabel(
      name: _walletLabel,
      createdAtMs: createdAtMs,
    ));
    final name = PasskeyService.displayNameForLabel(label);

    final settings = ref.read(settingsProvider.notifier);
    final creation = PasskeyWalletCreation(
      ceremonies: _ceremonies,
      addWallet: settings.addWallet,
      primeSpark: () => primeSparkConnect(ref),
    );
    // "Create a new wallet" on the start screen's offer handed over the
    // Kute Money passkey the wallet goes on ([_foundPasskey], taken on
    // entry). Any other home's passkey hands nothing over: new wallets
    // live on Kute Money's home.
    final found = onFound ?? _foundPasskey;
    final result = await creation.create(
      walletId: walletId,
      label: label,
      name: name,
      skipSignIn: skipSignIn,
      // Once per run: after the offer (here or on the start screen) the
      // creation signs in as before.
      discoverFirst: !PasskeyFoundHandoff.offeredThisSession,
      onFoundPasskey: found,
    );
    // Created: nothing handed over may outlive this flow.
    PasskeyFoundHandoff.clear();
    _foundPasskey = null;
    _attemptCreatedAtMs = null;
    _attemptWalletId = null;
    // The wallet is saved: nothing below may fail creation (a "failed"
    // creation would be retried as a SECOND wallet under a new label).
    // Each step is reported by kind only.
    try {
      TrackingService.walletCreated(
          type: 'hot',
          authMode: 'passkey',
          passkeyHome: result.home.analyticsValue);
      TrackingService.walletAdded(
        walletKind: 'hot',
        importMethod: 'passkey',
        network: 'spark',
        source: 'onboarding',
        passkeyHome: result.home.analyticsValue,
      );
    } catch (e) {
      _trackPostSaveFailed('track', e);
    }

    // Provision Polymarket in the background. The passkey-derived
    // seed plugs into the same Safe derivation as BIP39. The REAL
    // mnemonic string is required: `seed.toString()` is a debug
    // representation and silently broke provisioning at creation
    // (it self-healed later from the Polymarket screen).
    try {
      final polymarketMnemonic =
          await PasskeyService.mnemonicOfSeed(result.wallet.seed);
      if (polymarketMnemonic != null) {
        RecoveryCheck.record(settings, walletId, polymarketMnemonic);
        _ceremonies.scheduleProvisioningOrDefault(
          mnemonic: polymarketMnemonic,
          walletId: walletId,
          evmDerivationVersion: result.config.evmDerivationVersion,
        );
      }
    } catch (e) {
      _trackPostSaveFailed('provision', e);
    }
    return result;
  }

  static void _trackPostSaveFailed(String stage, Object e) {
    TrackingService.track('passkey_create_post_save_failed', params: {
      'stage': stage,
      'error_category': TrackingService.errorCategory(e),
    });
  }

  Future<void> _createBip39Wallet() async {
    final authModel = ref.read(authModelProvider);
    if (!ref.read(sessionUnlockedProvider)) {
      throw const SeedLockedException();
    }

    final walletId =
        '${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(1000)}';
    final mnemonic = await authModel.generateMnemonic();
    TrackingService.mnemonicGenerated();
    await authModel.setMnemonic(walletId, mnemonic);

    final config = WalletConfig(
      id: walletId,
      // Same user-chosen label as the passkey path, so the name the user
      // typed sticks whichever storage class the wallet lands on.
      name: _walletLabel.isEmpty ? 'Spending Wallet' : _walletLabel,
      sparkEnabled: true,
      evmDerivationVersion: EvmDerivationVersion.standardBip39,
      backedUp: false,
      // Brand new: its balance is known to be 0 before any sync.
      createdEmpty: true,
    );
    await ref.read(settingsProvider.notifier).addWallet(config);
    PasskeyFoundHandoff.clear();
    // Start the Spark connect now so it runs while the user is on the
    // survey and referral screens instead of when home first watches it.
    primeSparkConnect(ref);
    RecoveryCheck.record(
        ref.read(settingsProvider.notifier), walletId, mnemonic);
    TrackingService.walletCreated(type: 'hot', authMode: 'mnemonic');
    TrackingService.walletAdded(
      walletKind: 'hot',
      importMethod: 'create',
      network: 'spark',
      source: 'onboarding',
    );

    // A brand-new seed is a new affiliate identity. Clear any affiliate
    // code/session and wallet identity cached from a previously-active
    // wallet so the onboarding share screen (and the Earn tab) re-derive
    // and re-register for THIS wallet — otherwise they surface the previous
    // wallet's code. Both self-heal by pubkey on the next authWallet.
    await AffiliateService.wipe();
    await WalletIdentityService.wipe();

    Future.delayed(const Duration(seconds: 5), () {
      provisionPolymarketAccount(
        mnemonic: mnemonic,
        walletId: walletId,
        evmDerivationVersion: config.evmDerivationVersion,
      );
    });
  }

  void _goBack() {
    if (_isProcessing) return;
    TrackingService.track('passkey_choice_back_tapped',
        params: {'biometrics': _useBiometrics});
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/start');
    }
  }

  /// The platform's own name for the unlock method: Face ID or Touch ID on
  /// iOS, fingerprint or face unlock on Android. The screen uses this one
  /// term and never says biometrics or passkey.
  String _methodName(BuildContext context) => unlockMethodName(context,
      hasFace: _hasFace, hasFingerprint: _hasFingerprint);

  bool get _usesFace => _hasFace && (PlatformOs.isIOS || !_hasFingerprint);

  /// The wallet name stays out of the way: one quiet row with the current
  /// name and Rename, which opens the field in place. Continue still needs
  /// a non-empty name, so the field stays open until one is submitted.
  Widget _buildNameRow(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    if (!_renaming) {
      return InkWell(
        onTap: _isProcessing
            ? null
            : () {
                HapticFeedback.selectionClick();
                TrackingService.track('passkey_choice_rename_tapped');
                setState(() => _renaming = true);
              },
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 10.h),
          child: Row(
            children: [
              Text(l10n.walletName, style: AppTextStyles.bodySmall(context)),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  _walletLabel.isEmpty ? _defaultLabel : _walletLabel,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body(context)
                      .copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(width: 10.w),
              Text(
                l10n.rename,
                style: AppTextStyles.bodySmall(context).copyWith(
                  color: c.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return TextField(
      controller: _labelController,
      enabled: !_isProcessing,
      autofocus: true,
      textInputAction: TextInputAction.done,
      textCapitalization: TextCapitalization.words,
      maxLength: 30,
      scrollPadding: EdgeInsets.only(bottom: 120.h),
      style: AppTextStyles.body(context),
      onSubmitted: (_) {
        if (_walletLabel.isNotEmpty) setState(() => _renaming = false);
      },
      decoration: InputDecoration(
        hintText: l10n.walletName,
        counterText: '',
        filled: true,
        fillColor: c.surface,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: c.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: c.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(color: c.accent),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    final method = _methodName(context);
    final unavailable = _biometricsAvailable == false;
    final description = _biometricsAvailable == null
        ? l10n.walletsCheckingYourDevice
        : unavailable
            ? l10n.walletsNotAvailableOnDevice
            : _useBiometrics
                ? l10n.walletsNoRecoveryPhraseToManage
                : l10n.walletsWriteDown12WordsInstead;
    final account = passkeyAccountName(context);

    return PopScope(
      canPop: !_isProcessing && context.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_isProcessing) _goBack();
      },
      child: Scaffold(
        backgroundColor: c.background,
        appBar: AppBar(
          backgroundColor: c.background,
          elevation: 0,
          leading: _isProcessing ? null : KuteBackButton(onPressed: _goBack),
          automaticallyImplyLeading: false,
        ),
        body: PlatformSafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 16.h),
                      Center(
                        child: Container(
                          width: 80.w,
                          height: 80.w,
                          decoration: AppDecorations.card(context),
                          child: Icon(
                            _usesFace
                                ? Icons.face_rounded
                                : Icons.fingerprint_rounded,
                            size: 42.sp,
                            color: c.textPrimary,
                          ),
                        ),
                      ),
                      SizedBox(height: 24.h),
                      Text(
                        unavailable
                            ? l10n.passkeyChoiceTitleNoBiometrics
                            : l10n.passkeyChoiceTitle(method),
                        textAlign: TextAlign.center,
                        style: AppTextStyles.heading1(context),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        unavailable || !_useBiometrics
                            ? l10n.walletsWriteDown12WordsInstead
                            : l10n.passkeyChoiceSubtitle(method),
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall(context)
                            .copyWith(height: 1.5),
                      ),
                      SizedBox(height: 32.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 16.h),
                        decoration: AppDecorations.card(context),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.passkeyChoiceToggle(method),
                                      style: AppTextStyles.body(context)),
                                  SizedBox(height: 4.h),
                                  Text(description,
                                      style: AppTextStyles.bodySmall(context)
                                          .copyWith(height: 1.4)),
                                  // Name the manager that can hold the
                                  // wallet, so the user picks it up front
                                  // (a third-party one without PRF can't).
                                  if (_biometricsAvailable == true &&
                                      _useBiometrics &&
                                      passkeyWorksWith(context) != null) ...[
                                    SizedBox(height: 4.h),
                                    Text(
                                      passkeyWorksWith(context)!,
                                      style: AppTextStyles.bodySmall(context)
                                          .copyWith(
                                              height: 1.4,
                                              color: c.textTertiary),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Switch.adaptive(
                              value: _useBiometrics,
                              onChanged: !_isProcessing &&
                                      _biometricsAvailable == true
                                  ? (value) {
                                      HapticFeedback.selectionClick();
                                      if (value != _useBiometrics) {
                                        TrackingService.track(
                                            'passkey_choice_toggled',
                                            params: {'enabled': value});
                                      }
                                      setState(() => _useBiometrics = value);
                                    }
                                  : null,
                              activeTrackColor: c.accent,
                              activeThumbColor: contrastingOnColor(c.accent),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      _buildNameRow(context),
                      SizedBox(height: 16.h),
                      Text(
                        _useBiometrics
                            ? l10n.passkeyChoiceFooter(account)
                            : l10n.walletsShown12WordsWarning,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall(context)
                            .copyWith(height: 1.5),
                      ),
                      if (_haveWalletLink) ...[
                        SizedBox(height: 8.h),
                        AppTextButton(
                          key: const ValueKey('passkey-choice-have-wallet'),
                          text: l10n.passkeyChoiceHaveWallet,
                          onPressed: _isProcessing ? null : _goLogIn,
                        ),
                      ],
                      SizedBox(height: 24.h),
                      const Spacer(),
                      // THE BAR IS THE BUTTON (kute_bar_context.dart):
                      // Continue is the floating Sal bar's primary action.
                      KuteBarContextScope(
                        barContext: KuteBarContext.primary(
                          label: l10n.continueLabel,
                          onPrimary: _continue,
                          enabled: !_isProcessing &&
                              _walletLabel.isNotEmpty &&
                              _biometricsAvailable != null,
                          busy: _isProcessing,
                          source: 'passkey_choice',
                          disabledLabel: _walletLabel.isEmpty ? l10n.barNeedName : l10n.barNeedWait,
                        ),
                        child: SizedBox(height: kuteBarScrollClearance.h),
                      ),
                      // The greater of a comfortable gap and the
                      // home-indicator inset, never both: PlatformSafeArea
                      // leaves the bottom to the screen on iOS.
                      SizedBox(
                          height: max(
                              16.h, MediaQuery.of(context).padding.bottom)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Start the Bitcoin (Spark) connection for the wallet that was just
/// saved, the same way `completeUnlock` (lib/helpers/session_unlock.dart)
/// primes it after a PIN unlock: heal a poisoned resolution (an error
/// cached while no wallet existed, or a null instance) and read the
/// provider's future so the 3–10 s connect + first sync runs while the
/// user is still on the survey and referral screens, instead of starting
/// when the home card first watches it. Never awaited, never throws.
void primeSparkConnect(WidgetRef ref) {
  final current = ref.read(breezSDKProvider);
  final asData = current is AsyncData<BreezSdkSpark> ? current : null;
  final shouldReconnect = current is AsyncError ||
      (asData != null && asData.value.instance == null);
  if (shouldReconnect) ref.invalidate(breezSDKProvider);
  ref.read(breezSDKProvider.future).then((_) {}, onError: (_) {});
}

/// The quiet "Syncing your backup…" line shown while a passkey label this
/// device created is still waiting to be published. Renders nothing when
/// nothing is pending, so it costs no layout on the ordinary path. Reuses
/// the Receive screen's caption style; no new chrome.
class PasskeyBackupSyncingNote extends StatelessWidget {
  const PasskeyBackupSyncingNote({super.key});

  @override
  Widget build(BuildContext context) {
    // Both passkey homes' pending labels (with no Kute-home wallet, the
    // Breez set alone, as before).
    return ListenableBuilder(
      listenable: PasskeyService.allPendingLabels,
      builder: (context, _) {
        if (PasskeyService.allPendingLabelsNow.isEmpty) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: ReceiveCaption(text: context.l10n.passkeyBackupSyncing),
        );
      },
    );
  }
}

/// Which OS passkey sheet a ceremony ran. Carried on the cancel analytics
/// so a dismissed "sign in" sheet (a brand-new user who had no passkey)
/// is told apart from a dismissed "create" sheet.
enum PasskeySheet {
  signIn('sign_in'),
  create('create');

  const PasskeySheet(this.analyticsValue);
  final String analyticsValue;
}

/// The user dismissed the OS sheet named by [sheet]; nothing was created.
class PasskeySheetCancelled implements Exception {
  const PasskeySheetCancelled(this.sheet, this.cause,
      {required this.elapsedMs,
      this.home = PasskeyHome.breez,
      this.passkeyFound = false});
  final PasskeySheet sheet;
  final Object cause;

  /// The cancel came after a passkey had answered (the found offer's
  /// pinned sign-in): the caller must not offer a new passkey.
  final bool passkeyFound;

  /// The passkey home whose sheet was dismissed.
  final PasskeyHome home;

  /// How long the sheet was up before the cancel.
  final int elapsedMs;

  @override
  String toString() => 'PasskeySheetCancelled(${sheet.analyticsValue})';
}

/// The password manager behind the OS sheet named by [sheet] returned no
/// WebAuthn PRF key (PasskeyService.isPrfUnsupportedError): it cannot hold
/// a Kute wallet. Thrown before anything is saved.
class PasskeyPrfUnsupported implements Exception {
  const PasskeyPrfUnsupported(this.sheet, this.cause);
  final PasskeySheet sheet;
  final Object cause;

  @override
  String toString() => 'PasskeyPrfUnsupported(${sheet.analyticsValue})';
}

/// The discovery Create account ran first found wallets on the passkey
/// ([PasskeyWalletCreation] `discoverFirst`). Nothing was created, minted
/// or saved; the caller offers them (passkey_found_offer.dart).
class PasskeyWalletsFound implements Exception {
  const PasskeyWalletsFound(this.discovery);
  final PasskeyDiscovery discovery;

  @override
  String toString() => 'PasskeyWalletsFound(${discovery.labels.length})';
}

/// Web: the discovery Create account ran first resolved a passkey that holds
/// no wallet. Nothing was created; the caller asks for a tap before the
/// pinned sign-in on it (Safari may refuse a second WebAuthn call without
/// one). The phones go on to that sign-in straight away.
class PasskeyFoundEmpty implements Exception {
  const PasskeyFoundEmpty(this.discovery);
  final PasskeyDiscovery discovery;

  @override
  String toString() => 'PasskeyFoundEmpty';
}

/// The discovery Create account ran first failed for a reason other than
/// no passkey, a cancel, a password manager without PRF or a refused RP:
/// typically the relays that list the wallets could not be reached
/// (`PasskeyError.relayConnectionFailed` / `nostrReadFailed`). Nothing was
/// created or minted, and no recovery-phrase wallet replaces it: the caller
/// shows the connection message and lets the person retry.
class PasskeyDiscoveryFailed implements Exception {
  const PasskeyDiscoveryFailed(this.cause);
  final Object cause;

  @override
  String toString() => 'PasskeyDiscoveryFailed: $cause';
}

/// The Kute passkey a new wallet goes on, from a discovery: the new label
/// is derived on it (pinned to [credentialId]), and nothing is minted.
class FoundPasskeyCredential {
  const FoundPasskeyCredential(this.credentialId);

  /// Null when the platform surfaced no credential id.
  final Uint8List? credentialId;
}

/// A passkey step failed for a reason other than a cancel; [stage] names
/// it (`sign_in`, `create`, `mint_blocked`, `save`) for the fallback
/// analytics and the console.
class PasskeyStepFailed implements Exception {
  const PasskeyStepFailed(this.stage, this.cause);
  final String stage;
  final Object cause;

  @override
  String toString() => 'PasskeyStepFailed($stage): $cause';
}

/// What one creation produced, plus the per-step timings that ride on
/// `passkey_choice_passkey_selected`.
class PasskeyCreationResult {
  const PasskeyCreationResult({
    required this.wallet,
    required this.config,
    required this.path,
    required this.signInMs,
    required this.createMs,
    required this.saveMs,
    required this.totalMs,
    this.pendingFlagged = true,
    this.home = PasskeyHome.breez,
  });

  final Wallet wallet;
  final WalletConfig config;

  /// The passkey home the wallet was created on.
  final PasskeyHome home;

  /// Whether the label's pending-publish flag was stored before the save.
  final bool pendingFlagged;

  /// `sign_in` (an existing passkey derived the seed), `create` (none
  /// resolved, one was minted) or `create_after_cancel` (the user
  /// dismissed the sign-in sheet and accepted a fresh passkey).
  final String path;
  final int? signInMs;
  final int? createMs;
  final int saveMs;
  final int totalMs;

  Map<String, Object> get analyticsParams => {
        'path': path,
        if (signInMs != null) 'sign_in_ms': signInMs!,
        if (createMs != null) 'create_ms': createMs!,
        'save_ms': saveMs,
        'total_ms': totalMs,
        'pending_flagged': pendingFlagged,
        'passkey_home': home.analyticsValue,
      };
}

/// The platform-facing pieces of passkey creation, each replaceable in
/// tests. Null fields fall through to the real services.
class PasskeyCeremonies {
  const PasskeyCeremonies({
    this.signIn,
    this.register,
    this.hasLegacyCredential,
    this.hasKnownCredential,
    this.cacheLabel,
    this.markPending,
    this.publishLabel,
    this.scheduleProvisioning,
    this.kute,
  });

  /// The Kute home new wallets are created on (production: Kute Money's
  /// RP `kutemoney.com`, [PasskeyHomeCeremonies.home]), tried FIRST for
  /// every new wallet when set; the fields above are the Breez home, used
  /// as before when this is null and, on iOS / Android, as the fallback
  /// when the platform refuses that RP before any credential exists.
  /// Production always sets it; tests that inject Breez-only ceremonies
  /// leave it null and run the Breez flow exactly as it was.
  final PasskeyHomeCeremonies? kute;

  /// Whether this device knows a credential on [home]'s RP. A Kute home
  /// these ceremonies do not create on counts as known (never mint).
  Future<bool> hasKnownCredentialOn(PasskeyHome home) {
    if (home == PasskeyHome.breez) return hasKnownCredentialOrDefault();
    final k = kute;
    if (k == null || k.home != home) return Future<bool>.value(true);
    return k.hasKnownCredentialOrDefault();
  }

  /// Derive [label] from an existing passkey (OS sign-in sheet). Must
  /// throw the SDK's typed errors: a cancel, or `CredentialNotFound`.
  final Future<Wallet> Function(String label)? signIn;

  /// Mint a passkey named [displayName] and derive [label] from it (OS
  /// create sheet), with `excludeCredentials` from every known id.
  final Future<Wallet> Function(String label, String displayName)? register;

  /// Whether this device holds a legacy (pre-2.x) credential, which blocks
  /// minting.
  final Future<bool> Function()? hasLegacyCredential;

  /// Whether this device knows any passkey credential at all (0.17 pin or
  /// legacy signals).
  final Future<bool> Function()? hasKnownCredential;
  final Future<void> Function(String label)? cacheLabel;

  /// Store the label as pending publish, BEFORE the wallet record is
  /// written. Must throw when the flag could not be stored.
  final Future<void> Function(String label)? markPending;

  /// Start the background label publish. Never awaited by creation.
  final void Function(String label)? publishLabel;
  final void Function({
    required String mnemonic,
    required String walletId,
    required EvmDerivationVersion evmDerivationVersion,
  })? scheduleProvisioning;

  Future<Wallet> signInOrDefault(String label) => signIn != null
      ? signIn!(label)
      // Existing passkey → derive this label's seed (breez signIn()).
      // legacy: false — the CREATE flow on the new-SDK client; the config
      // is stamped 'breez-0.17' to match. getWallet pins to the stored
      // 0.17 credential when one exists and persists whatever resolved.
      // Prefer immediately available credentials: a device with no local
      // passkey fails fast with CredentialNotFound instead of showing a
      // sign-in sheet (see PasskeyService.getWallet).
      : PasskeyService.getWallet(
          label: label, legacy: false, preferImmediatelyAvailable: true);

  Future<Wallet> registerOrDefault(String label, String displayName) =>
      register != null
          ? register!(label, displayName)
          : PasskeyService.createWallet(
              label: label, userDisplayName: displayName);

  Future<bool> hasLegacyCredentialOrDefault() async {
    if (hasLegacyCredential != null) return hasLegacyCredential!();
    final legacyPin = await PasskeyPrfService.pinnedCredentialId();
    return legacyPin != null ||
        await PasskeyPrfService.hasRegisteredCredential();
  }

  Future<bool> hasKnownCredentialOrDefault() => hasKnownCredential != null
      ? hasKnownCredential!()
      : PasskeyService.hasKnownCredential();

  Future<void> cacheLabelOrDefault(String label) =>
      cacheLabel != null ? cacheLabel!(label) : PasskeyService.cacheLabel(label);

  Future<void> markPendingOrDefault(String label) => markPending != null
      ? markPending!(label)
      : PasskeyService.markLabelPendingForIdentity(label);

  void publishLabelOrDefault(String label) {
    if (publishLabel != null) {
      publishLabel!(label);
    } else {
      unawaited(
          PasskeyService.publishLabelInBackground(label, trigger: 'create'));
    }
  }

  void scheduleProvisioningOrDefault({
    required String mnemonic,
    required String walletId,
    required EvmDerivationVersion evmDerivationVersion,
  }) {
    if (scheduleProvisioning != null) {
      scheduleProvisioning!(
        mnemonic: mnemonic,
        walletId: walletId,
        evmDerivationVersion: evmDerivationVersion,
      );
      return;
    }
    Future.delayed(const Duration(seconds: 5), () {
      provisionPolymarketAccount(
        mnemonic: mnemonic,
        walletId: walletId,
        evmDerivationVersion: evmDerivationVersion,
      );
    });
  }
}

/// The Kute-home pieces of passkey creation (on [home], by default Kute
/// Money's, [PasskeyService.kuteMoney]), each replaceable in tests. Null
/// fields fall through to the real service of [home].
/// A Kute RP is a different RP from Breez's, so none of the Breez-home
/// guards that exist because of the shared RP apply here: no legacy
/// (pre-2.x) mint block, no legacy pin in `excludeCredentials`, and the
/// device-wide cached label (a Breez / legacy value) is never written.
class PasskeyHomeCeremonies {
  const PasskeyHomeCeremonies({
    this.platformRefusesRp,
    this.signIn,
    this.register,
    this.hasKnownCredential,
    this.markPending,
    this.publishLabel,
    this.discover,
    this.signInOnCredential,
    this.breezFallback = !kIsWeb,
    this.tapBeforeFoundSignIn = kIsWeb,
    this.web = kIsWeb,
    this.silentCheck,
    this.home = PasskeyHomes.newWalletHome,
  });

  /// The Kute home these ceremonies run on and stamp new wallets with:
  /// Kute Money's (`'kute-2'`). Never the legacy `kutewallet.com` home.
  final PasskeyHome home;

  PasskeyHomeService get _service => PasskeyService.home(home);

  /// The web's create order (see [PasskeyWalletCreation]): a browser that
  /// knows no Kute passkey and cannot check silently creates straight away.
  final bool web;

  /// Whether this browser can ask for a passkey without showing a sheet
  /// when there is none ([webauthnImmediateMediation]).
  final Future<bool> Function()? silentCheck;

  Future<bool> silentCheckOrDefault() =>
      silentCheck != null ? silentCheck!() : webauthnImmediateMediation();

  /// Whether a discovery that found a passkey with no wallet stops for a
  /// tap before the pinned sign-in ([PasskeyFoundEmpty]): the web (Safari
  /// may refuse a second WebAuthn call without one). The phones go on.
  final bool tapBeforeFoundSignIn;

  /// Recovery discovery on Kute's RP (one sign-in, no label): the labels
  /// the passkey holds and its credential id. Create account's first
  /// ceremony on a device that knows no Kute credential.
  final Future<PasskeyDiscovery> Function()? discover;

  /// Derive [label] on the discovered passkey, pinned to [credentialId].
  final Future<Wallet> Function(String label, Uint8List? credentialId)?
      signInOnCredential;

  /// Asked with prefer immediately available credentials, as the create
  /// sign-in always was: a phone (or a browser with immediate mode) with
  /// no Kute passkey fails fast with `CredentialNotFound`.
  Future<PasskeyDiscovery> discoverOrDefault() => discover != null
      ? discover!()
      : _service.discoverWallets(preferImmediatelyAvailable: true);

  Future<Wallet> signInOnCredentialOrDefault(
          String label, Uint8List? credentialId) =>
      signInOnCredential != null
          ? signInOnCredential!(label, credentialId)
          : _service.getWallet(
              label: label,
              credentialId: credentialId,
              preferImmediatelyAvailable: true);

  /// The platform's pre-ceremony verdict that this app is not associated
  /// with Kute's RP (iOS AASA probe; never true on Android or the web).
  final Future<bool> Function()? platformRefusesRp;
  final Future<Wallet> Function(String label)? signIn;
  final Future<Wallet> Function(String label, String displayName)? register;
  final Future<bool> Function()? hasKnownCredential;
  final Future<void> Function(String label)? markPending;
  final void Function(String label)? publishLabel;

  /// Whether a platform refusal of Kute's RP may fall back to creating on
  /// Breez's (iOS / Android). The web has no Breez home at all.
  final bool breezFallback;

  Future<bool> platformRefusesRpOrDefault() => platformRefusesRp != null
      ? platformRefusesRp!()
      : _service.platformReportsNotAssociated();

  /// Quiet sign-in on Kute's RP (prefer immediately available
  /// credentials, so a device with no Kute passkey fails fast with
  /// `CredentialNotFound` instead of showing a sheet).
  Future<Wallet> signInOrDefault(String label) => signIn != null
      ? signIn!(label)
      : _service.getWallet(label: label, preferImmediatelyAvailable: true);

  Future<Wallet> registerOrDefault(String label, String displayName) =>
      register != null
          ? register!(label, displayName)
          : _service.createWallet(label: label, userDisplayName: displayName);

  Future<bool> hasKnownCredentialOrDefault() => hasKnownCredential != null
      ? hasKnownCredential!()
      : _service.hasKnownCredential();

  Future<void> markPendingOrDefault(String label) => markPending != null
      ? markPending!(label)
      : _service.markLabelPendingForIdentity(label);

  void publishLabelOrDefault(String label) {
    if (publishLabel != null) {
      publishLabel!(label);
    } else {
      unawaited(
          _service.publishLabelInBackground(label, trigger: 'create'));
    }
  }
}

/// The platform refused Kute's RP before any credential existed; [stage]
/// names where (`domain_check`, `sign_in`, `create`). Internal to
/// [PasskeyWalletCreation]: it becomes the Breez fallback on iOS / Android
/// and a [PasskeyStepFailed] on the web.
class _KuteRpRefused implements Exception {
  const _KuteRpRefused(this.stage, this.cause);
  final String stage;
  final Object? cause;
}

/// Passkey wallet creation, step by step, with no network on the path:
///
/// 0. With [PasskeyCeremonies.kute] set (production), everything below
///    runs on Kute Money's RP first, stamped `'kute-2'`. Only when the
///    platform refuses that RP BEFORE any credential exists (the iOS
///    domain-association verdict, or a ceremony failing with
///    [PasskeyService.isRpNotAssociatedError]) does creation fall back to
///    the Breez flow below, unchanged and stamped `'breez-0.17'` — on iOS
///    and Android only; the web stops there. A failure after a Kute
///    credential exists (`createdButNotDerived`, a cancel, anything else)
///    never falls back.
///
/// 1. Sign in first (unless [create] is told to skip it): derive the new
///    label from WHATEVER passkey the account already has, so one
///    Apple / Google account never gets a second credential, even across
///    reinstalls (the passkey lives in iCloud Keychain / Google, not in
///    local state). Asked with "prefer immediately available credentials",
///    so a device with no passkey fails fast instead of showing a sheet.
///    A browser without that silent mode shows its ordinary sign-in sheet
///    instead; closing it is a cancel, and the caller then offers a new
///    passkey.
///    WE FOUND YOUR WALLET (founder, 1 December 2026), Kute's home with
///    `discoverFirst`: when this device or browser knows no Kute credential,
///    the first ceremony is a DISCOVERY instead. Wallets on the passkey:
///    [PasskeyWalletsFound], nothing created. A passkey with none: the new
///    label is derived on it, pinned to its credential. No passkey: as
///    below. `onFoundPasskey` (the offer's "Create a new wallet") derives
///    the label on the found passkey directly; nothing is ever minted then.
/// 2. Only the typed `CredentialNotFound` may mint; every other failure
///    surfaces (it lands on the recovery-phrase fallback). A device that
///    holds a legacy (0.15.1-era) credential never mints either
///    (`passkey_create_mint_blocked`).
/// 3. Mint + derive in one `register()` ceremony, with `excludeCredentials`
///    from every known id; the user's name becomes the credential's
///    OS-visible display name.
/// 4. Cache the label locally, flag it pending publish, then SAVE the
///    wallet with `backedUp: false`: it is backed up once its label is on
///    the relay (the settings model flips it when the publish lands), and
///    the existing reminder shows until then.
/// 5. Prime the Spark connect, then publish the label in the background:
///    creation returns while the publish is still in flight, so a slow
///    link no longer holds the spinner (`PasskeyService.publishLabel…`).
///    A label that did not land is retried after the next ceremony and
///    on app resume / unlock while the identity is primed; on a warm
///    device that runs no ceremony, the reminder's passkey confirmation
///    publishes it.
///
/// ONE passkey, MANY wallets: Breez derives a DISTINCT seed per label off
/// the same passkey (seed = f(PRF, label)), so a single recover-side
/// discovery sign-in lists all of the user's wallets.
class PasskeyWalletCreation {
  PasskeyWalletCreation({
    required this.ceremonies,
    required this.addWallet,
    required this.primeSpark,
  });

  final PasskeyCeremonies ceremonies;
  final Future<void> Function(WalletConfig config) addWallet;
  final void Function() primeSpark;

  /// True when the error is the user dismissing the OS passkey ceremony
  /// (as opposed to a real failure or an unsupported platform). Typed
  /// check first (`PasskeyError.prf(userCancelled)` on the 0.23 SDK),
  /// then the legacy channel's `USER_CANCELLED` / message fallback.
  static bool isUserCancelled(Object e) {
    if (e is PlatformException && e.code == 'USER_CANCELLED') return true;
    return PasskeyService.isUserCancelledError(e);
  }

  /// [discoverFirst]: on Kute's home, a device that knows no Kute
  /// credential runs a discovery instead of the label-deriving sign-in
  /// (see step 1). [onFoundPasskey]: derive the label on that discovered
  /// Kute passkey, pinned to its credential; no discovery, no mint.
  Future<PasskeyCreationResult> create({
    required String walletId,
    required String label,
    required String name,
    bool skipSignIn = false,
    bool discoverFirst = false,
    FoundPasskeyCredential? onFoundPasskey,
  }) async {
    final kute = ceremonies.kute;
    if (kute != null) {
      try {
        return await _createOnKute(kute,
            walletId: walletId,
            label: label,
            name: name,
            skipSignIn: skipSignIn,
            discoverFirst: discoverFirst,
            onFound: onFoundPasskey);
      } on _KuteRpRefused catch (e) {
        // The web has no other home: the failure surfaces as any other
        // (the caller's recovery-phrase fallback). Nor does a creation on
        // a Kute passkey that answered: no passkey is minted on Breez's RP
        // beside it.
        if (!kute.breezFallback || onFoundPasskey != null) {
          throw PasskeyStepFailed(e.stage, e.cause ?? e);
        }
        // iOS / Android: nothing exists on Kute's RP. Create on Breez's,
        // exactly as before Kute had a home.
      }
    }

    final total = Stopwatch()..start();
    Wallet wallet;
    String path;
    int? signInMs;
    int? createMs;

    if (skipSignIn) {
      wallet = await _register(label, name, total);
      createMs = total.elapsedMilliseconds;
      path = 'create_after_cancel';
    } else {
      final signIn = Stopwatch()..start();
      try {
        wallet = await ceremonies.signInOrDefault(label);
        signInMs = signIn.elapsedMilliseconds;
        path = 'sign_in';
      } catch (e) {
        signInMs = signIn.elapsedMilliseconds;
        if (isUserCancelled(e)) {
          throw PasskeySheetCancelled(PasskeySheet.signIn, e,
              elapsedMs: signInMs);
        }
        // The sign-in resolved a passkey whose manager returns no PRF key
        // (one a third-party manager made earlier, say). Never mint over
        // it here: the caller asks the user first.
        if (PasskeyService.isPrfUnsupportedError(e)) {
          throw PasskeyPrfUnsupported(PasskeySheet.signIn, e);
        }
        // ONLY the typed "no credential resolved" verdict may mint. A
        // string gate once let timeouts, auth failures and ceremony
        // collisions fall through to register(), silently minting a
        // SECOND credential on the shared RP — which forks the Nostr
        // label identity and hides every wallet created under the first
        // credential (the recovery regression).
        if (!PasskeyService.isCredentialNotFoundError(e)) {
          throw PasskeyStepFailed('sign_in', e);
        }
        if (await ceremonies.hasLegacyCredentialOrDefault()) {
          TrackingService.track('passkey_create_mint_blocked');
          throw PasskeyStepFailed('mint_blocked', e);
        }
        final create = Stopwatch()..start();
        wallet = await _register(label, name, create);
        createMs = create.elapsedMilliseconds;
        path = 'create';
      }
    }

    try {
      await ceremonies.cacheLabelOrDefault(label);
    } catch (e) {
      throw PasskeyStepFailed('save', e);
    }
    // The label is flagged pending BEFORE the record exists, so a kill
    // between the save and the publish still leaves it to be retried. A
    // flag that could not be stored is reported (by kind) and creation
    // goes on: the wallet works locally either way.
    var pendingFlagged = true;
    try {
      await ceremonies.markPendingOrDefault(label);
    } catch (e) {
      pendingFlagged = false;
      TrackingService.track('passkey_label_pending_flag_failed', params: {
        'error_category': TrackingService.errorReason(e),
      });
    }
    final config = WalletConfig(
      id: walletId,
      name: name,
      sparkEnabled: true,
      evmDerivationVersion: EvmDerivationVersion.standardBip39,
      // Not backed up until the label is on the relay: without it the
      // wallet never appears in passkey recovery on another device. The
      // settings model flips this when the publish lands
      // (PasskeyService.labelPublishedHandler); meanwhile the existing
      // backup reminder shows, and its one passkey confirmation publishes
      // the label (PasskeyService.finishLabelBackup).
      backedUp: false,
      isPasskey: true,
      passkeyLabel: label,
      // VINTAGE STAMP: created through the 0.17.1 PasskeyClient, so
      // every future seed resolution routes through the new SDK path.
      // (Legacy pre-2.x wallets carry null here and reconstruct via
      // PasskeyService.getLegacySeed instead.)
      passkeyProvider: 'breez-0.17',
      // Brand new: its balance is known to be 0 before any sync.
      createdEmpty: true,
    );
    final save = Stopwatch()..start();
    try {
      await addWallet(config);
    } catch (e) {
      throw PasskeyStepFailed('save', e);
    }
    final saveMs = save.elapsedMilliseconds;
    // Saved: from here nothing may fail creation (the caller would retry
    // it as a SECOND wallet under a new label). Reported by kind only.
    try {
      primeSpark();
    } catch (e) {
      TrackingService.track('passkey_create_post_save_failed', params: {
        'stage': 'prime_spark',
        'error_category': TrackingService.errorCategory(e),
      });
    }
    try {
      ceremonies.publishLabelOrDefault(label);
    } catch (e) {
      TrackingService.track('passkey_create_post_save_failed', params: {
        'stage': 'publish',
        'error_category': TrackingService.errorCategory(e),
      });
    }
    return PasskeyCreationResult(
      wallet: wallet,
      config: config,
      path: path,
      signInMs: signInMs,
      createMs: createMs,
      saveMs: saveMs,
      totalMs: total.elapsedMilliseconds,
      pendingFlagged: pendingFlagged,
    );
  }

  /// Steps 1–5 on Kute's RP. Throws [_KuteRpRefused] ONLY while no Kute
  /// credential exists and the platform refused the RP: the pre-ceremony
  /// domain verdict, or a sign-in / create ceremony that failed with
  /// [PasskeyService.isRpNotAssociatedError] (a `PasskeyError.prf`, never
  /// `createdButNotDerived`). Every other outcome is final: a cancel, a
  /// password manager without PRF, any other failure, or the saved wallet.
  Future<PasskeyCreationResult> _createOnKute(
    PasskeyHomeCeremonies kute, {
    required String walletId,
    required String label,
    required String name,
    required bool skipSignIn,
    bool discoverFirst = false,
    FoundPasskeyCredential? onFound,
  }) async {
    final home = kute.home;
    final total = Stopwatch()..start();
    if (await kute.platformRefusesRpOrDefault()) {
      throw const _KuteRpRefused('domain_check', null);
    }
    Wallet wallet;
    String path;
    int? signInMs;
    int? createMs;

    Future<Wallet> register(Stopwatch sw) async {
      try {
        return await kute.registerOrDefault(label, name);
      } catch (e) {
        if (isUserCancelled(e)) {
          throw PasskeySheetCancelled(PasskeySheet.create, e,
              elapsedMs: sw.elapsedMilliseconds, home: home);
        }
        if (PasskeyService.isPrfUnsupportedError(e)) {
          throw PasskeyPrfUnsupported(PasskeySheet.create, e);
        }
        if (PasskeyService.isRpNotAssociatedError(e)) {
          throw _KuteRpRefused('create', e);
        }
        throw PasskeyStepFailed('create', e);
      }
    }

    // THE SIGN-IN ALWAYS COMES FIRST, on the web as on the phones
    // (founder, 1 December 2026: "we should just check if there is one
    // and create a new label"). From 26 November to 1 December the web
    // skipped it in a browser that knew no Kute credential and could not
    // sign in silently, to spare a new user the browser's empty sign-in
    // sheet; a web create mints with a fresh random user id, so every
    // such browser (a new one, a private tab, cleared site data) added
    // another passkey to the same Apple / Google account, each with its
    // own wallets and all carrying the same name. Now a browser without
    // the silent mode shows its ordinary sign-in sheet: an existing
    // passkey derives the new label and nothing is minted; a person with
    // none closes the sheet and is offered a new passkey
    // (`_offerCreateNewPasskey`, then [skipSignIn]).

    // The new label on a passkey a discovery found. Whatever fails here,
    // nothing is minted: a passkey answered, and a second one beside it
    // would split the person's wallets (a cancel is marked so the caller
    // does not offer a new passkey either).
    Future<Wallet> signInOnFound(Uint8List? credentialId, Stopwatch sw) async {
      try {
        return await kute.signInOnCredentialOrDefault(label, credentialId);
      } catch (e) {
        if (isUserCancelled(e)) {
          throw PasskeySheetCancelled(PasskeySheet.signIn, e,
              elapsedMs: sw.elapsedMilliseconds,
              home: home,
              passkeyFound: true);
        }
        if (PasskeyService.isPrfUnsupportedError(e)) {
          throw PasskeyPrfUnsupported(PasskeySheet.signIn, e);
        }
        throw PasskeyStepFailed('sign_in', e);
      }
    }

    // WE FOUND YOUR WALLET (founder, 1 December 2026): a device or browser
    // that knows no Kute credential yet DISCOVERS first instead of deriving
    // the new label, so a passkey that already holds wallets is offered
    // before anything is created ([PasskeyWalletsFound]). A passkey with no
    // wallet listed gets the new label, pinned to the discovered
    // credential; no passkey (the typed not-found) mints as before, and a
    // closed sheet is the same sign-in cancel as before.
    final unknownHere = !skipSignIn &&
        onFound == null &&
        !await kute.hasKnownCredentialOrDefault();

    // A BROWSER THAT CANNOT CHECK SILENTLY CREATES STRAIGHT AWAY (founder,
    // 1 December 2026, on Safari's "You don't have any passkeys saved for
    // this website" sheet shown to a new person before the create: "first
    // sign in is asking if i have passkey, which is wrong"). No platform
    // answers "is there a passkey" without showing its own sheet; the
    // phones and a browser with the immediate mode fail fast and silently
    // when there is none, Safari cannot. So on the web, in a browser that
    // remembers no Kute passkey and has no silent mode, Create account
    // creates, with no sign-in or discovery sheet first. The way in for
    // someone who already has a wallet there is Log in (the start screen,
    // and "I already have a wallet" on the passkey screen). The cost,
    // known and accepted: a person with a passkey who taps Create account
    // in such a browser gets a second passkey.
    final createFirst =
        unknownHere && kute.web && !await kute.silentCheckOrDefault();
    final discovering = unknownHere && discoverFirst && !createFirst;

    if (createFirst) {
      wallet = await register(total);
      createMs = total.elapsedMilliseconds;
      path = 'create';
    } else if (skipSignIn) {
      wallet = await register(total);
      createMs = total.elapsedMilliseconds;
      path = 'create_after_cancel';
    } else if (onFound != null) {
      final signIn = Stopwatch()..start();
      wallet = await signInOnFound(onFound.credentialId, signIn);
      signInMs = signIn.elapsedMilliseconds;
      path = 'sign_in';
    } else if (discovering) {
      final signIn = Stopwatch()..start();
      PasskeyDiscovery? discovery;
      try {
        discovery = await kute.discoverOrDefault();
      } catch (e) {
        signInMs = signIn.elapsedMilliseconds;
        if (isUserCancelled(e)) {
          throw PasskeySheetCancelled(PasskeySheet.signIn, e,
              elapsedMs: signInMs, home: home);
        }
        if (PasskeyService.isPrfUnsupportedError(e)) {
          throw PasskeyPrfUnsupported(PasskeySheet.signIn, e);
        }
        if (PasskeyService.isRpNotAssociatedError(e)) {
          throw _KuteRpRefused('sign_in', e);
        }
        // ONLY the typed "no credential resolved" verdict may mint. Any
        // other failure (the relays unreachable, say) creates nothing at
        // all: no mint, and no recovery-phrase wallet either.
        if (!PasskeyService.isCredentialNotFoundError(e)) {
          throw PasskeyDiscoveryFailed(e);
        }
      }
      if (discovery != null) {
        if (discovery.labels.isNotEmpty) throw PasskeyWalletsFound(discovery);
        if (kute.tapBeforeFoundSignIn) throw PasskeyFoundEmpty(discovery);
        wallet = await signInOnFound(discovery.credentialId, signIn);
        signInMs = signIn.elapsedMilliseconds;
        path = 'sign_in';
      } else {
        final create = Stopwatch()..start();
        wallet = await register(create);
        createMs = create.elapsedMilliseconds;
        path = 'create';
      }
    } else {
      final signIn = Stopwatch()..start();
      try {
        wallet = await kute.signInOrDefault(label);
        signInMs = signIn.elapsedMilliseconds;
        path = 'sign_in';
      } catch (e) {
        signInMs = signIn.elapsedMilliseconds;
        if (isUserCancelled(e)) {
          throw PasskeySheetCancelled(PasskeySheet.signIn, e,
              elapsedMs: signInMs, home: home);
        }
        if (PasskeyService.isPrfUnsupportedError(e)) {
          throw PasskeyPrfUnsupported(PasskeySheet.signIn, e);
        }
        if (PasskeyService.isRpNotAssociatedError(e)) {
          throw _KuteRpRefused('sign_in', e);
        }
        // As on Breez's RP: ONLY the typed "no credential resolved"
        // verdict may mint, so one Apple / Google account never gets a
        // second Kute credential.
        if (!PasskeyService.isCredentialNotFoundError(e)) {
          throw PasskeyStepFailed('sign_in', e);
        }
        final create = Stopwatch()..start();
        wallet = await register(create);
        createMs = create.elapsedMilliseconds;
        path = 'create';
      }
    }

    // A Kute credential exists from here on: nothing below falls back.
    var pendingFlagged = true;
    try {
      await kute.markPendingOrDefault(label);
    } catch (e) {
      pendingFlagged = false;
      TrackingService.track('passkey_label_pending_flag_failed', params: {
        'error_category': TrackingService.errorReason(e),
      });
    }
    final config = WalletConfig(
      id: walletId,
      name: name,
      sparkEnabled: true,
      evmDerivationVersion: EvmDerivationVersion.standardBip39,
      // Backed up once its label is on Kute's relay identity (the
      // settings model's Kute-home handler flips it).
      backedUp: false,
      isPasskey: true,
      passkeyLabel: label,
      // VINTAGE STAMP: derived on this Kute home's RP ('kute-2' for Kute
      // Money), so every future seed resolution routes to that home.
      passkeyProvider: PasskeyHomes.markerFor(home),
      createdEmpty: true,
    );
    final save = Stopwatch()..start();
    try {
      await addWallet(config);
    } catch (e) {
      throw PasskeyStepFailed('save', e);
    }
    final saveMs = save.elapsedMilliseconds;
    try {
      primeSpark();
    } catch (e) {
      TrackingService.track('passkey_create_post_save_failed', params: {
        'stage': 'prime_spark',
        'error_category': TrackingService.errorCategory(e),
      });
    }
    try {
      kute.publishLabelOrDefault(label);
    } catch (e) {
      TrackingService.track('passkey_create_post_save_failed', params: {
        'stage': 'publish',
        'error_category': TrackingService.errorCategory(e),
      });
    }
    return PasskeyCreationResult(
      wallet: wallet,
      config: config,
      path: path,
      signInMs: signInMs,
      createMs: createMs,
      saveMs: saveMs,
      totalMs: total.elapsedMilliseconds,
      pendingFlagged: pendingFlagged,
      home: home,
    );
  }

  Future<Wallet> _register(String label, String name, Stopwatch sw) async {
    try {
      return await ceremonies.registerOrDefault(label, name);
    } catch (e) {
      if (isUserCancelled(e)) {
        throw PasskeySheetCancelled(PasskeySheet.create, e,
            elapsedMs: sw.elapsedMilliseconds);
      }
      // The create sheet made a passkey in a manager that returned no PRF
      // key (`createdButNotDerived`): nothing can be derived from it.
      if (PasskeyService.isPrfUnsupportedError(e)) {
        throw PasskeyPrfUnsupported(PasskeySheet.create, e);
      }
      throw PasskeyStepFailed('create', e);
    }
  }
}
