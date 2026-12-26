// lib/screens/creation/start.dart
//
// The welcome screen. Web groups the two actions with Sal. Native keeps
// Log in above the floating Create account bar.
//
// WE FOUND YOUR WALLET (founder, 1 December 2026: "if we detect a passkey
// we instantly open a sheet saying we have detected that you have had a
// wallet with you. would you like to recover it?"): on iOS and Android,
// when the app has NO wallet at all, one quiet passkey discovery runs after
// the first frame, at most ONCE per install (PasskeyStartCheck in
// passkey_found_offer.dart: Breez's home, then Kute Money's only when
// Breez's reported no wallet, so nobody gets two system sheets they did not
// ask for; the offer's "Find newer wallets" asks the other home on a tap).
// A phone with no passkey on either home fails fast on both and nothing
// shows; closing the system sheet changes
// nothing either. Found wallets open the offer: Restore goes through the
// PIN screens in recovery mode to the existing restore with the chosen
// wallet in memory; Create a new wallet goes through the normal create
// path, which then asks no discovery again. Never on the web, and never
// for a share arrival (its own onboarding sheets come first). Log in stays
// the manual way.

import 'dart:async';
import 'dart:math';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kute/screens/shared/kute_dog_rig.dart';
import 'package:kute/screens/shared/kute_wordmark.dart';
import 'package:kute/platform/kute_layout.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/helpers/passkey_account_name.dart';
import 'package:kute/providers/settings_provider.dart';
import 'package:kute/screens/creation/passkey_found_offer.dart';
import 'package:kute/screens/creation/set_pin.dart';
import 'package:kute/services/share_targets.dart';
import 'package:local_auth/local_auth.dart';
import 'package:kute/screens/home/components/kute_shell_bar.dart'
    show KuteBarPrimaryButton, KuteBarSecondaryPill;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/services/tracking_service.dart';
import 'package:kute/platform/platform_caps.dart';
import 'package:kute/platform/kute_wide_frames.dart';

class Start extends ConsumerStatefulWidget {
  const Start({
    super.key,
    @visibleForTesting this.passkeyCheck,
    @visibleForTesting this.localAuth,
  });

  /// Test seam: the first-open passkey check. Null: the real one.
  final PasskeyStartCheck? passkeyCheck;

  /// Test seam: the unlock-method probe. Null: the real one.
  final LocalAuthentication? localAuth;

  @override
  ConsumerState<Start> createState() => _StartState();
}

class _StartState extends ConsumerState<Start> with TickerProviderStateMixin {
  late AnimationController _entranceController;
  late AnimationController _breatheController;

  // Staggered entrance animations
  late Animation<double> _logoFade;
  late Animation<double> _logoScale;
  late Animation<double> _headlineFade;
  late Animation<double> _buttonsFade;
  late Animation<Offset> _buttonsSlide;

  // The background wash breathing
  late Animation<double> _breathe;

  @override
  void initState() {
    super.initState();
    TrackingService.onboardingStartedOnce();
    trackOnboardingStep('welcome');

    _entranceController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _breatheController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    // Logo: 0% - 30%
    _logoFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOutBack),
      ),
    );

    // Headline: 15% - 45%
    _headlineFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.15, 0.45, curve: Curves.easeOut),
    );

    // Buttons: 55% - 80%
    _buttonsFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.55, 0.8, curve: Curves.easeOut),
    );
    _buttonsSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.55, 0.85, curve: Curves.easeOutCubic),
      ),
    );

    _breathe = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _breatheController, curve: Curves.easeInOut),
    );

    // Animation starts are deferred to didChangeDependencies so we can
    // honour the platform "reduce motion" setting (read off MediaQuery,
    // which is only reliable after initState). See _startAnimations.

    // A fresh start screen (back from the PIN screens by their fallback,
    // say) begins no offer flow: nothing handed over survives it.
    PasskeyFoundHandoff.clear();
    // The phones' one quiet look for wallets already under a passkey
    // (see the header). Everything else waits on /recover_wallet.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_checkForPasskeyWallets());
    });
  }

  Future<void> _checkForPasskeyWallets() async {
    final check = widget.passkeyCheck ?? const PasskeyStartCheck();
    if (!mounted || !check.applies) return;
    if (ref.read(settingsProvider).wallets.isNotEmpty) return;
    // A share arrival's own onboarding sheets come first: one at a time.
    if (ShareTargets.arrivedThroughShare) return;
    // Once per install, whatever the outcome.
    if (!check.claim()) return;
    final wallets = await check.run();
    if (!mounted || wallets.isEmpty || !_onTop()) return;
    final method = await _unlockMethodName();
    // Checked again after the probe: a tap on Log in or Create account in
    // that window must never get the offer over the PIN screen.
    if (!mounted || !_onTop()) return;
    final choice = await showPasskeyFoundOffer(
      context,
      wallets: wallets,
      surface: PasskeyFoundSurface.start,
      methodName: method,
    );
    if (!mounted) return;
    switch (choice.action) {
      case PasskeyFoundAction.restore:
        // The PIN first (recovery mode), then the restore with this
        // wallet already in hand (recover_choice.dart).
        PasskeyFoundHandoff.holdRestore(choice.wallet!,
            walletCount: ref.read(settingsProvider).wallets.length);
        ref.read(recoveryModeProvider.notifier).state = true;
        _pushPinForOffer();
      case PasskeyFoundAction.createNew:
        // The normal create path: on the Kute Money passkey that was
        // found, or, with Breez-home wallets only, on Kute Money's home as
        // creation does today (a refused Kute Money RP falls back to Breez
        // there, as ever).
        final kute = choice.wallet;
        if (kute != null) {
          PasskeyFoundHandoff.holdCreate(kute.home, kute.credentialId,
              walletCount: ref.read(settingsProvider).wallets.length);
        }
        ref.read(recoveryModeProvider.notifier).state = false;
        _pushPinForOffer();
      case PasskeyFoundAction.dismissed:
      case PasskeyFoundAction.findOtherHome: // never closes the sheet
        break;
    }
  }

  /// The start screen is the route on top (the person has not moved on).
  bool _onTop() => ModalRoute.of(context)?.isCurrent ?? true;

  /// The PIN screens for the offer's own continuation. Backing out of them
  /// to this screen drops the hand-off: it belongs to that flow alone.
  void _pushPinForOffer() {
    context.push('/set_pin').then((_) {
      if (mounted && _onTop()) PasskeyFoundHandoff.clear();
    });
  }

  /// The phone's own unlock name for the offer (Face ID, Touch ID,
  /// fingerprint), read quietly; unknown: the platform's usual name.
  Future<String> _unlockMethodName() async {
    var hasFace = false;
    var hasFingerprint = false;
    try {
      final types = await (widget.localAuth ?? LocalAuthentication())
          .getAvailableBiometrics()
          .timeout(const Duration(seconds: 2));
      hasFace = types.contains(BiometricType.face);
      hasFingerprint = types.contains(BiometricType.fingerprint);
    } catch (_) {}
    if (!mounted) return '';
    return unlockMethodName(context,
        hasFace: hasFace, hasFingerprint: hasFingerprint);
  }

  bool _animationsStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The web page is actionable from the first frame. Only Sal moves.
    if (KuteLayout.web || _animationsStarted) return;
    _animationsStarted = true;

    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    if (reduceMotion) {
      // Skip the entrance and the breathing background wash: snap
      // straight to the final composed frame.
      _entranceController.value = 1.0;
      // Haptics still fire on a single beat so the "arrival" cue survives
      // without the looping/staggered motion.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) HapticFeedback.heavyImpact();
      });
      return;
    }

    _entranceController.forward();
    _breatheController.repeat(reverse: true);
    // One beat as Sal lands, after he has scaled in (~0.35 of the 2 s
    // entrance = ~700 ms). The echo and the decay tail that chased the
    // spark burst went with it (founder, 27 November 2026).
    Future.delayed(const Duration(milliseconds: 650), () {
      if (mounted) HapticFeedback.heavyImpact();
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _breatheController.dispose();
    super.dispose();
  }

  void _begin({required bool recover}) {
    // A manual choice always supersedes a previous passkey offer.
    PasskeyFoundHandoff.clear();
    TrackingService.onboardingCtaTapped(
        recover ? 'already_have_wallet' : 'get_started');
    ref.read(recoveryModeProvider.notifier).state = recover;
    context.push('/set_pin');
  }

  @override
  Widget build(BuildContext context) {
    if (KuteLayout.web) {
      return _WebWelcome(
        create: () => _begin(recover: false),
        logIn: () => _begin(recover: true),
      );
    }
    final c = context.colors;
    final isLight = !context.isDark;
    final accentColor = isLight ? c.accent : context.colors.accent;

    return Scaffold(
      backgroundColor: c.background,
      body: Stack(
        children: [
          // Across the whole window, never cut at the form column's sides.
          Positioned.fill(
            child:
                KuteFullBleed(child: _buildBackground(c, accentColor, isLight)),
          ),
          PlatformSafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 28.w),
              child: Column(
                children: [
                  const Spacer(flex: 3),

                  // Sal on his own (founder, 27 November 2026: the
                  // lightning burst around him is gone), in the same
                  // 220 box it filled, so the column keeps its rhythm.
                  FadeTransition(
                    opacity: _logoFade,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: Hero(
                        tag: 'app_logo',
                        child: SizedBox(
                          width: 220.w,
                          height: 220.w,
                          child: Center(
                            child: SalIdleDirector(
                              scene: SalIdleScene.welcome,
                              minGap: const Duration(seconds: 1),
                              maxGap: const Duration(seconds: 3),
                              size: 160.w,
                              fallback: KuteDogIdle(size: 160.w),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 28.h),

                  // Hero tagline — mirrors the website: "Change starts
                  // with **you.**" with the accent landing on "you.".
                  FadeTransition(
                    opacity: _headlineFade,
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 40.sp,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.6,
                          height: 1.05,
                          fontFamily:
                              Theme.of(context).textTheme.bodyLarge?.fontFamily,
                        ),
                        children: [
                          // Both halves are localized. This was the very
                          // first screen of the app and the only words on
                          // it were hardcoded English, so a Portuguese
                          // user was greeted in a language they may not
                          // read, before anything else had happened.
                          TextSpan(
                            text: context.l10n.startTaglineLead,
                            style: TextStyle(color: c.textPrimary),
                          ),
                          TextSpan(
                            text: context.l10n.startTaglineAccent,
                            style: TextStyle(color: accentColor),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(flex: 4),

                  _buildActions(c, accentColor, isLight),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground(
      AppColorsExtension c, Color accentColor, bool isLight) {
    return AnimatedBuilder(
      animation: _breathe,
      builder: (context, _) {
        final t = _breathe.value;
        return Stack(
          children: [
            Container(
              decoration: isLight
                  ? BoxDecoration(color: c.background)
                  : BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [c.gradientTop, c.gradientBottom],
                      ),
                    ),
            ),
            Positioned(
              top: -140.h + (10.h * sin(t * pi)),
              right: -80.w,
              child: Container(
                width: 360.w,
                height: 360.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      accentColor.withValues(
                          alpha: isLight ? 0.06 + 0.02 * t : 0.10 + 0.04 * t),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -40.h - (15.h * sin(t * pi * 0.7)),
              left: -100.w,
              child: Container(
                width: 280.w,
                height: 280.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      (isLight ? accentColor : c.surfaceLight)
                          .withValues(alpha: isLight ? 0.04 : 0.12 + 0.04 * t),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildActions(AppColorsExtension c, Color accentColor, bool isLight) {
    final l10n = context.l10n;
    // ONE PAIR (founder, 1 December 2026: "make the i already have an
    // account more clear ... like login"; the fintech pattern, Sign up and
    // Log in as two real buttons; recover_choice.dart's pair): Log in is
    // a pill of the bar's own height in the light look right above Create
    // account, the bar. Both the wider of their two widths, at most the
    // page's own width (its 24 gutters), centred.
    final width = min(
        MediaQuery.sizeOf(context).width - 48.w,
        max(
            KuteBarPrimaryButton.widthFor(context, l10n.createAccount),
            KuteBarSecondaryPill.widthFor(
                context, l10n.startLogIn)));
    return FadeTransition(
      opacity: _buttonsFade,
      child: SlideTransition(
        position: _buttonsSlide,
        child: Column(
          children: [
            Center(
              child: KuteBarSecondaryPill(
                label: l10n.startLogIn,
                width: width,
                onTap: () => _begin(recover: true),
              ),
            ),
            // THE BAR IS THE BUTTON (kute_bar_context.dart): Create account
            // is the floating Sal bar's primary action.
            KuteBarContextScope(
              barContext: KuteBarContext.primary(
                label: l10n.createAccount,
                onPrimary: () => _begin(recover: false),
                source: 'start',
                disabledLabel: null,
                pairedWidth: width,
              ),
              // The pill 12 above the bar (founder, 1 November 2026), the
              // bar centred at the pair's width: the room the bar takes,
              // less the 20 the column keeps under it.
              child: SizedBox(
                  height: KuteBarPrimaryButton.roomUnder(context,
                          pageToFoot: !PlatformOs.isAndroid) -
                      20.h),
            ),
          ],
        ),
      ),
    );
  }
}

/// Web entry is one group, including the buttons. The start route is
/// already silent in the floating bar, so there is no second CTA.
class _WebWelcome extends StatelessWidget {
  const _WebWelcome({required this.create, required this.logIn});

  final VoidCallback create;
  final VoidCallback logIn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final label = KuteBarPrimaryButton.labelStyle(context);
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        minimum: const EdgeInsets.all(24),
        child: LayoutBuilder(builder: (context, box) {
          final compact = box.maxHeight < 460;
          final size = min(
              box.maxWidth, (box.maxHeight * .23).clamp(88.0, 176.0).toDouble());
          return Center(
            child: SingleChildScrollView(
              child: SizedBox(
                width: 272,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(child: _WelcomeSal(size: size)),
                    SizedBox(height: compact ? 4 : 10),
                    Semantics(
                      header: true,
                      child: KuteWordmark(size: compact ? 36 : 46),
                    ),
                    SizedBox(height: compact ? 24 : 40),
                    FilledButton(
                      onPressed: create,
                      style: FilledButton.styleFrom(
                        backgroundColor: context.ctaFill,
                        foregroundColor: context.ctaOnColor,
                        minimumSize: const Size(0, KuteBarPrimaryButton.height),
                        textStyle: label,
                      ),
                      child:
                          Text(l10n.createWallet, textAlign: TextAlign.center),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: logIn,
                      style: TextButton.styleFrom(
                        foregroundColor: context.colors.textPrimary,
                        textStyle: label.copyWith(fontWeight: FontWeight.w500),
                        minimumSize: const Size(0, 48),
                      ),
                      child: Text(l10n.startLogIn, textAlign: TextAlign.center),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _WelcomeSal extends StatelessWidget {
  const _WelcomeSal({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SalIdleDirector(
          scene: SalIdleScene.welcome,
          minGap: const Duration(seconds: 1),
          maxGap: const Duration(seconds: 3),
          size: size,
          fallback: KuteDogIdle(size: size),
        ),
      );
}

/// THE BRAND SIDE of a split screen on EXPANDED (round three, founder 25
/// November 2026: "it must be all occupying full screen when we can";
/// kute_split_screen.dart): the Start screen's own hero, Sal idling over
/// the tagline (no burst around him since 27 November 2026), on its
/// breathing background wash across the whole half. No entrance (the
/// steps after Start show it already composed, so moving between steps
/// never replays it) and no haptics; the wash breathes unless Reduce
/// Motion is on.
class StartBrandSide extends StatefulWidget {
  const StartBrandSide({super.key});

  @override
  State<StartBrandSide> createState() => _StartBrandSideState();
}

class _StartBrandSideState extends State<StartBrandSide>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breatheController = AnimationController(
    duration: const Duration(seconds: 4),
    vsync: this,
  );
  late final Animation<double> _breathe =
      CurvedAnimation(parent: _breatheController, curve: Curves.easeInOut);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (KuteLayout.web) return;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduce) {
      _breatheController.stop();
      _started = false;
    } else if (!_started) {
      _started = true;
      _breatheController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _breatheController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isLight = !context.isDark;
    final accent = c.accent;
    return LayoutBuilder(builder: (context, constraints) {
      final w = constraints.maxWidth;
      final h = constraints.maxHeight;
      if (KuteLayout.web) {
        // The PIN form carries its own wordmark.
        return Center(child: _WelcomeSal(size: min(240.0, min(w, h) * .55)));
      }
      // The Start screen's 220 box around Sal, a little larger on a wide
      // half.
      final box = (w * 0.42).clamp(220.0, 320.0);
      final scale = box / 220;
      return AnimatedBuilder(
        animation: _breathe,
        builder: (context, _) {
          final t = _breathe.value;
          return Stack(
            fit: StackFit.expand,
            children: [
              // The app's background, as the form half's: the seam
              // between the halves is no line, only the glow fading out.
              ColoredBox(color: c.background),
              // The Start screen's two glows, sized to the half. Each
              // fades out whole before the seam (a radial glow cut at the
              // half's edge would stand as a hard vertical line); they
              // bleed off the window's own edges only.
              Positioned(
                top: -h * 0.16 + (10 * sin(t * pi)),
                right: w * 0.06,
                child: _glow(
                  w * 0.85,
                  accent.withValues(
                      alpha: isLight ? 0.06 + 0.02 * t : 0.10 + 0.04 * t),
                ),
              ),
              Positioned(
                bottom: -h * 0.06 - (15 * sin(t * pi * 0.7)),
                left: -w * 0.18,
                child: _glow(
                  w * 0.7,
                  (isLight ? accent : c.surfaceLight)
                      .withValues(alpha: isLight ? 0.04 : 0.12 + 0.04 * t),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: box,
                        height: box,
                        child: Center(
                          child: SalIdleDirector(
                            scene: SalIdleScene.welcome,
                            minGap: const Duration(seconds: 1),
                            maxGap: const Duration(seconds: 3),
                            size: 160 * scale,
                            fallback: KuteDogIdle(size: 160 * scale),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 40 * min(scale, 1.3),
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.6,
                            height: 1.05,
                            fontFamily: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.fontFamily,
                          ),
                          children: [
                            TextSpan(
                              text: context.l10n.startTaglineLead,
                              style: TextStyle(color: c.textPrimary),
                            ),
                            TextSpan(
                              text: context.l10n.startTaglineAccent,
                              style: TextStyle(color: accent),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      );
    });
  }

  Widget _glow(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, Colors.transparent]),
        ),
      );
}
