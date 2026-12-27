import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/platform/kute_wide_frames.dart' show KuteSideFlow;
import 'package:kute/providers/advisor_provider.dart';
import 'package:kute/screens/search/unified_search_screen.dart'
    show kuteSearchLoading;
import 'package:kute/screens/shared/kute_bar_context.dart';
import 'package:kute/screens/shared/sal_reactions.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/screens/shared/kute_dog_scenes.dart';
import 'package:kute/screens/shared/kute_morph_label.dart';
import 'package:kute/screens/shared/kute_motion.dart';
import 'package:kute/screens/shared/receive_arrow_glyph.dart'
    show GlyphPressScope;
import 'package:kute/services/tracking_service.dart';
import 'package:kute/theme/app_theme.dart';
import 'package:kute/theme/kute_bar_surface.dart';
import 'package:kute/theme/kute_motion.dart';

/// One money verb in the dock. Each dock host supplies its own pair, because
/// only the host knows which two verbs its surface runs (Send / Receive on a
/// bitcoin surface, Deposit / Withdraw on Investing and Predictions).
/// [trackingId] is the categorical action key sent to PostHog; a null
/// [onTap] renders the button disabled, same as the old sheet tile did.
/// The [solid] action gets extra label weight, while [strongIcon] asks
/// for maximum glyph contrast. Every action has the same flat surface.
class KuteDockAction {
  const KuteDockAction({
    required this.label,
    required this.icon,
    required this.trackingId,
    required this.onTap,
    this.strongIcon = false,
    this.solid = false,
    this.caption,
    this.soon = false,
    this.glyph,
  });

  final String label;

  /// The verb's icon; [glyph], when given, is drawn in its place.
  final IconData icon;

  /// A glyph drawn in code instead of [icon] (the moving Receive arrow,
  /// [ReceiveArrowGlyph]), given the colour and size the icon would have
  /// had, so it follows the button's fill and theme. The button pings it
  /// on each press ([GlyphPressScope]).
  final Widget Function(Color color, double size)? glyph;
  final String trackingId;
  final VoidCallback? onTap;
  final bool strongIcon;
  final bool solid;

  /// A second, quieter line under the label saying what the verb moves
  /// ("\$ & stocks" under Send on Dollars), when the one word is too vague
  /// and a longer label would not fit under a square (founder, 1 November
  /// 2026).
  final String? caption;

  /// Not live yet: drawn at the unavailable opacity, not tappable, with
  /// the caption reading "Soon" (Connect AI, founder 1 November 2026).
  final bool soon;
}

/// A single, opaque dock keeps the actions readable over scrolling lists.
/// The right-hand button opens the current surface's search when available.
class KuteBottomActionBar extends ConsumerWidget {
  final VoidCallback? onSearch;
  final String source;
  final List<KuteDockAction> actions;
  final ValueChanged<double>? onHeightChanged;

  const KuteBottomActionBar({
    super.key,
    this.onSearch,
    this.source = 'unknown',
    this.actions = const [],
    this.onHeightChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    // Same default as the search sheet it opens: Sal is assumed available
    // until the capability check says otherwise.
    final aiEnabled =
        onSearch != null && (ref.watch(aiEnabledProvider).valueOrNull ?? true);
    final searchLabel =
        aiEnabled ? context.l10n.searchYourWallet : context.l10n.searchAction;

    // Android's navigation bar inset ends right under the dock, where
    // iOS leaves the home indicator's breathing room, so Android lifts
    // the dock a little more off it.
    final bottomGap =
        defaultTargetPlatform == TargetPlatform.android ? 12.h : 2.h;
    if (actions.isEmpty && onSearch != null) {
      // No money verbs down here (they sit under the balance, once), and
      // no pill of the dock's own either: the ONE pill of the app is the
      // shell-level bar (kute_shell_bar.dart; founder, 31 October 2026:
      // two bars at once on the Dollars home). The dock keeps the pill's
      // room, so the lists under it still clear the bar.
      final room = SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(12.w, 0, 12.w, bottomGap),
          child: const SizedBox(
              key: ValueKey('dock-bar-room'), height: _kDockPillHeight),
        ),
      );
      return onHeightChanged == null
          ? room
          : _DockHeightReporter(onChanged: onHeightChanged!, child: room);
    }
    final dock = ColoredBox(
        color: c.background,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(12.w, 0, 12.w, bottomGap),
            child:
                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              for (var i = 0; i < actions.length; i++) ...[
                if (i > 0) SizedBox(width: 10.w),
                Expanded(
                  child: KuteDockActionButton(
                    action: actions[i],
                    source: source,
                    isLight: isLight,
                  ),
                ),
              ],
              if (onSearch != null) ...[
                if (actions.isEmpty) const Spacer(),
                SizedBox(width: 10.w),
                Tooltip(
                  message: searchLabel,
                  child: SizedBox.square(
                    dimension: 54,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          // One tap, one event here; the search sheet then
                          // reports its own search_opened.
                          TrackingService.bottomBarTapped(
                              element: 'dock_search', source: source);
                          onSearch!();
                        },
                        child: Semantics(
                          button: true,
                          label: searchLabel,
                          child: Center(
                            child: aiEnabled
                                // Sal holding a big magnifying glass to his
                                // eye, filling most of the square; still while
                                // a sheet covers the dock or the app is away.
                                ? KuteStillWhenCovered(
                                    child: KuteDogMagnifier(
                                      size: 46,
                                      lensColor: c.textPrimary,
                                    ),
                                  )
                                // The plain magnifier at the same visual size
                                // as Sal's glass (a fixed size, as his is).
                                : Icon(Icons.search_rounded,
                                    size: 34, color: c.textPrimary),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ]),
          ),
        ));
    final reported = onHeightChanged == null
        ? dock
        : _DockHeightReporter(onChanged: onHeightChanged!, child: dock);
    // A dock with its own search square (another wallet's tab: Receive ·
    // Send · Sal) IS that surface's door to search: the shell bar's pill
    // stays away while it is up, rather than sitting on its buttons
    // (round two: the pill is at the foot on a laptop too).
    if (onSearch == null) return reported;
    return KuteBarContextScope(
      barContext: const KuteBarContext.hidden(),
      // Only while its tab is the one on screen (a parked tab's tickers
      // are off): the Dollars tab beside it keeps its own bar.
      active: TickerMode.valuesOf(context).enabled,
      child: reported,
    );
  }
}

/// The money verbs of a surface in one row under its balance, each once:
/// Receive · Send on a bitcoin surface, Add · Withdraw on
/// Investments. The same buttons the dock wore, so nothing changes hands;
/// the dock itself is left to search and Sal.
class KuteActionRow extends StatelessWidget {
  const KuteActionRow({super.key, required this.actions, required this.source});

  final List<KuteDockAction> actions;
  final String source;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return Row(
      key: const ValueKey('kute-action-row'),
      children: [
        for (var i = 0; i < actions.length; i++) ...[
          if (i > 0) SizedBox(width: 10.w),
          Expanded(
            child: KuteDockActionButton(
              action: actions[i],
              source: source,
              isLight: isLight,
            ),
          ),
        ],
      ],
    );
  }
}

/// Compact actions sit directly under the balance. The entire cell,
/// including its label and any caption, is one press target.
class KuteCompactActions extends StatelessWidget {
  const KuteCompactActions(
      {super.key, required this.actions, required this.source});

  final List<KuteDockAction> actions;
  final String source;

  @override
  Widget build(BuildContext context) => Row(
        key: const ValueKey('kute-compact-actions'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final action in actions)
            Expanded(child: _CompactAction(action: action, source: source)),
        ],
      );
}

class _CompactAction extends StatelessWidget {
  const _CompactAction({required this.action, required this.source});

  final KuteDockAction action;
  final String source;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return _ActionTarget(
      action: action,
      source: source,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: 30,
              child: Center(child: _icon(action, c.textPrimary, 22)),
            ),
            const SizedBox(height: 4),
            Text(
              action.label,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: 13.sp,
                fontWeight: action.solid ? FontWeight.w600 : FontWeight.w500,
                letterSpacing: -0.1,
              ),
            ),
            if (action.caption != null || action.soon)
              Text(
                action.soon ? context.l10n.actionSoon : action.caption!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Currency glyphs have thinner strokes than the arrows.
Widget _icon(KuteDockAction action, Color color, double size) {
  final currency = action.icon == Icons.currency_bitcoin_rounded ||
      action.icon == Icons.attach_money_rounded;
  return action.glyph?.call(color, size) ??
      Icon(action.icon, color: color, size: currency ? size * 1.2 : size);
}

/// Share press feedback, semantics, disabled state and analytics across
/// compact actions, the floating dock and the desktop toolbar.
class _ActionTarget extends StatelessWidget {
  const _ActionTarget({
    required this.action,
    required this.source,
    required this.child,
    this.sideFlow = false,
  });

  final KuteDockAction action;
  final String source;
  final Widget child;
  final bool sideFlow;

  @override
  Widget build(BuildContext context) {
    final enabled = action.onTap != null && !action.soon;
    void activate() {
      HapticFeedback.lightImpact();
      TrackingService.quickAction(action.trackingId, source: source);
      if (sideFlow) {
        KuteSideFlow.run(action.onTap!);
      } else {
        action.onTap!();
      }
    }

    final target = KutePressable(
      enabled: enabled,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? activate : null,
          child: child,
        ),
      ),
    );
    return Opacity(
      opacity: enabled ? 1 : (action.solid ? 0.35 : 0.45),
      child: Semantics(
        button: true,
        enabled: enabled,
        label: action.label,
        excludeSemantics: true,
        onTap: enabled ? activate : null,
        child: action.glyph == null
            ? target
            : GlyphPressScope(enabled: enabled, child: target),
      ),
    );
  }
}

class KuteDockActionButton extends StatelessWidget {
  const KuteDockActionButton({
    super.key,
    required this.action,
    required this.source,
    required this.isLight,
  });

  final KuteDockAction action;
  final String source;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    final foreground = context.colors.textPrimary;
    final iconColor = action.strongIcon
        ? (isLight ? Colors.black : Colors.white)
        : foreground;
    return _ActionTarget(
      action: action,
      source: source,
      child: SizedBox(
        height: 54,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _icon(action, iconColor, 20.sp),
            SizedBox(width: 8.w),
            Flexible(
              child: Text(
                action.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: foreground,
                  fontSize: 15.sp,
                  fontWeight: action.solid ? FontWeight.w600 : FontWeight.w500,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The floating pill's height (a hair more with a second line).
const double _kDockPillHeight = 50;
const double _kDockPillTallHeight = 56;

/// A floating action needs contrast over scrolling content. Folded to
/// Sal alone, it keeps the hit area without a background or halo.
class KuteSalPill extends StatelessWidget {
  const KuteSalPill({
    super.key,
    required this.label,
    this.sublabel,
    this.clip = 'search',
    this.aiEnabled = true,
    this.collapsed = false,
    this.salCue = 0,
    this.salSize = kSalPillGlyphSize,
    this.badge,
    this.onSalFrame,
    this.width,
    required this.onTap,
  });

  /// The pill exactly this wide, its words at the left (the search field
  /// in the desktop top bar, kute_top_nav_bar.dart); null: as wide as its
  /// words.
  final double? width;

  final String label;
  final String? sublabel;
  final String clip;
  final bool aiEnabled;

  /// The control folded to Sal alone, a [collapsedSize] target (the shell bar
  /// while a market page scrolls down): the text slides out and the width
  /// follows it on the chip spring; the tap still opens the same sheet.
  final bool collapsed;

  /// Bumped to play [clip] from its start once at 1.3x and then loop (the
  /// bar arriving on a market page); 0 plays it as it is.
  final int salCue;
  final VoidCallback onTap;

  /// Sal's side. The share action leaves room for a badge.
  final double salSize;

  /// Optional badge drawn just past the bottom right corner.
  final Widget? badge;

  /// Every frame Sal's clip shows ([SalSprite.onFrame]): repaint from it.
  final ValueChanged<SalSpriteFrame>? onSalFrame;

  /// The collapsed target's side.
  static const double collapsedSize = 52;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    // DARK IN LIGHT MODE (founder, 7 November 2026; kute_bar_surface.dart):
    // the primary button's fill and white words, the second line quieter;
    // a white pill blended into the white cards behind it. White in dark
    // mode (founder, 2 November 2026: on dark the white pill reads far
    // better than the surface grey), its ink dark there.
    final fill =
        isLight ? KuteBarSurface.fill(context) : KuteBarSurface.whiteFill;
    final labelColor = isLight ? KuteBarSurface.ink : KuteBarSurface.inkOnWhite;
    final sublabelColor =
        isLight ? KuteBarSurface.quietInk : KuteBarSurface.quietInkOnWhite;
    // The glyph is the words' ink: on the dark-mode white pill the
    // theme's text colour was white on white (the plain magnifier shown
    // while the backend's policy has not loaded, and Sal's rig fallback).
    final glyphColor = collapsed ? context.colors.textPrimary : labelColor;
    final reduce = kuteReduceMotion(context);
    final height = collapsed
        ? collapsedSize
        : (sublabel == null ? _kDockPillHeight : _kDockPillTallHeight);
    // Reduce Motion: at once.
    final duration = reduce ? Duration.zero : KuteMotion.chipDuration;
    final text = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.fade,
          style: TextStyle(
            color: labelColor,
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        if (sublabel != null)
          Text(
            sublabel!,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.fade,
            style: TextStyle(
              color: sublabelColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.1,
            ),
          ),
      ],
    );
    return Semantics(
      button: true,
      label: sublabel == null ? label : '$label, $sublabel',
      onTap: onTap,
      excludeSemantics: true,
      child: KutePressable(
        child: _withBadge(AnimatedContainer(
          key: const ValueKey('dock-search-pill'),
          duration: duration,
          curve: reduce ? Curves.linear : KuteMotion.chip,
          height: height,
          width: collapsed ? null : width,
          decoration: BoxDecoration(
            color: collapsed ? Colors.transparent : fill,
            borderRadius: KuteBarSurface.radius,
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: KuteBarSurface.radius,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              borderRadius: KuteBarSurface.radius,
              onTap: onTap,
              child: AnimatedPadding(
                duration: duration,
                curve: reduce ? Curves.linear : KuteMotion.settle,
                padding: collapsed
                    ? EdgeInsets.symmetric(
                        horizontal: (collapsedSize - salSize) / 2)
                    : EdgeInsets.fromLTRB(8.w, 0, 18.w, 0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    aiEnabled
                        ? _SalPillGlyph(
                            lensColor: glyphColor,
                            clip: clip,
                            cue: salCue,
                            size: salSize,
                            onFrame: onSalFrame)
                        : SizedBox(
                            width: collapsed ? salSize : 22 + 12.w,
                            child: Icon(Icons.search_rounded,
                                size: 22, color: glyphColor),
                          ),
                    // The width follows the text on the chip spring;
                    // the text itself slides up and out, in from below
                    // (the primary button's morph, kute_morph_label.dart).
                    // Collapsed, the text (and its gap) is gone: the
                    // leaving words overflow the empty box, so the width
                    // springs down while they slide out under the
                    // shrinking edge, not after they have gone.
                    Flexible(
                      child: KuteMorphSize(
                        alignment: Alignment.centerLeft,
                        child: KuteMorphLabel(
                          child: collapsed
                              ? const SizedBox.shrink(
                                  key: ValueKey('sal-pill-collapsed'))
                              : Padding(
                                  key: ValueKey('$label|$sublabel'),
                                  padding: EdgeInsets.only(left: 6.w),
                                  // The two lines are sized in .sp: on a
                                  // tablet they outgrow the 56 pill, so
                                  // they scale down there (never up),
                                  // laid out in the pill's width as ever
                                  // (a long label still fades at its end).
                                  child: LayoutBuilder(
                                    builder: (context, box) => FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment: Alignment.centerLeft,
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                            maxWidth: box.maxWidth),
                                        child: text,
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )),
      ),
    );
  }

  /// [pill] with [badge] over its bottom right, past the target's edges
  /// by [kSalPillBadgeOverhang]; the badge takes no taps of its own.
  Widget _withBadge(Widget pill) {
    final badge = this.badge;
    if (badge == null) return pill;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        pill,
        Positioned(
          right: -kSalPillBadgeOverhang,
          bottom: -kSalPillBadgeOverhang,
          child: IgnorePointer(child: badge),
        ),
      ],
    );
  }
}

/// Sal's side in the Sal pill and its collapsed circle (the toast's too:
/// kute_bar_surface.dart).
const double kSalPillGlyphSize = KuteBarSurface.salSize;

/// How far a [KuteSalPill.badge] (26 across with its ring) stands past
/// the collapsed circle's right and bottom edges: its centre sits on the
/// circle's 45 degree radius, 4 inside the edge.
const double kSalPillBadgeOverhang = 2.5;

/// Sal in the pill (see [KuteBottomActionBar]): the `search` clip, 1.8x
/// while results load, `happy` for 600 ms when they land, then `search`
/// again. The static glyph until the sheets exist. A [cue] (the bar
/// arriving on a market page) plays the clip from its start once at 1.3x,
/// then looping. A reaction ([SalReactions], sal_reactions.dart: a cheer
/// for money in, a wink for a fill, a shake for an error, a think for a
/// long load) plays once over whatever he wears and crossfades back.
class _SalPillGlyph extends StatefulWidget {
  const _SalPillGlyph({
    required this.lensColor,
    this.clip = 'search',
    this.cue = 0,
    this.size = kSalPillGlyphSize,
    this.onFrame,
  });

  final Color lensColor;

  /// The context's clip at rest (`search`, `share`, `idle`).
  final String clip;

  /// See [KuteSalPill.salCue].
  final int cue;

  /// See [KuteSalPill.salSize].
  final double size;

  /// See [KuteSalPill.onSalFrame].
  final ValueChanged<SalSpriteFrame>? onFrame;

  @override
  State<_SalPillGlyph> createState() => _SalPillGlyphState();
}

class _SalPillGlyphState extends State<_SalPillGlyph> {
  bool _loading = false;
  bool _happy = false;
  bool _intro = false;
  Timer? _happyTimer;
  SalReactionEvent? _reaction;

  /// Another Sal is performing (a toast, a result sheet, the money
  /// journey; SalSpotlight): the pass on screen plays out and holds.
  bool _yield = false;

  @override
  void initState() {
    super.initState();
    _loading = kuteSearchLoading.value;
    kuteSearchLoading.addListener(_onLoading);
    SalReactions.current.addListener(_onReaction);
    SalSpotlight.changes.addListener(_onSpotlight);
    _reaction = SalReactions.current.value;
    _yield = SalSpotlight.held;
    _intro = widget.cue != 0;
  }

  void _onSpotlight() {
    final held = SalSpotlight.held;
    if (!mounted || held == _yield) return;
    setState(() => _yield = held);
  }

  void _onReaction() {
    final event = SalReactions.current.value;
    if (event == null || event == _reaction) return;
    setState(() => _reaction = event);
  }

  /// The reaction played (or could not be read): back to the context's clip.
  void _reactionDone(SalReactionEvent event) {
    SalReactions.clear(event);
    if (mounted && _reaction == event) setState(() => _reaction = null);
  }

  @override
  void didUpdateWidget(covariant _SalPillGlyph old) {
    super.didUpdateWidget(old);
    if (old.cue != widget.cue) {
      _intro = widget.cue != 0;
    } else if (old.clip != widget.clip) {
      // Another clip took over mid-intro: it plays as it is.
      _intro = false;
    }
  }

  void _onLoading() {
    final loading = kuteSearchLoading.value;
    if (loading == _loading) return;
    // A search that lasts 2 s: Sal thinks (sal_reactions.dart).
    SalReactions.loading(kuteSearchLoading, loading);
    final landed = _loading && !loading;
    setState(() {
      _loading = loading;
      if (landed) _happy = true;
    });
    if (landed) {
      _happyTimer?.cancel();
      _happyTimer = Timer(const Duration(milliseconds: 600), () {
        if (mounted) setState(() => _happy = false);
      });
    }
  }

  @override
  void dispose() {
    _happyTimer?.cancel();
    kuteSearchLoading.removeListener(_onLoading);
    SalReactions.current.removeListener(_onReaction);
    SalSpotlight.changes.removeListener(_onSpotlight);
    // A load this glyph reported ends with it.
    SalReactions.loading(kuteSearchLoading, false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final rig = KuteStillWhenCovered(
        child: KuteDogMagnifier(
            size: size * 34 / kSalPillGlyphSize, lensColor: widget.lensColor));
    final reaction = _reaction;
    final clip = reaction != null
        ? reaction.clip
        : _loading
            ? 'search'
            : (_happy ? 'happy' : widget.clip);
    final intro = reaction == null && _intro && clip == widget.clip;
    final oneShot = intro || reaction != null;
    // The clip switch crossfades as the primary button's Sal does
    // (KuteMorphFace: 150 ms, at once under Reduce Motion).
    // A new cue restarts the clip (its key), so the intro begins at
    // frame 0; once through, the same sprite loops on from its last frame.
    // A reaction is keyed by its number, so the same one twice plays twice.
    return KuteMorphFace(
      child: SalSprite(
        key: ValueKey(reaction != null
            ? 'reaction-$clip#${reaction.seq}'
            : '$clip#${widget.cue}'),
        clip: clip,
        size: size,
        speed: _loading && reaction == null ? 1.4 : (intro ? 1.3 : 1.0),
        loop: oneShot || _yield ? false : null,
        onComplete: reaction != null
            ? () => _reactionDone(reaction)
            : intro
                ? () {
                    if (mounted) setState(() => _intro = false);
                  }
                : null,
        // A reaction clip that is not there: back to the context's clip.
        onUnavailable: reaction != null ? () => _reactionDone(reaction) : null,
        onFrame: widget.onFrame,
        // A clip that cannot be read: `happy` stands in for the share and
        // idle faces and a reaction, the rig (the magnifier, search's
        // glyph) under that and for search.
        fallback: clip == 'share' || clip == 'idle' || reaction != null
            ? SalSprite(clip: 'happy', size: size, fallback: rig)
            : rig,
      ),
    );
  }
}

/// Report real layout height so large text and safe areas cannot hide the
/// final scroll item behind the floating dock.
class _DockHeightReporter extends SingleChildRenderObjectWidget {
  const _DockHeightReporter({required this.onChanged, required super.child});
  final ValueChanged<double> onChanged;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderDockHeight(onChanged);

  @override
  void updateRenderObject(
      BuildContext context, _RenderDockHeight renderObject) {
    renderObject.onChanged = onChanged;
  }
}

class _RenderDockHeight extends RenderProxyBox {
  _RenderDockHeight(this.onChanged);
  ValueChanged<double> onChanged;
  double? _previousHeight;

  @override
  void performLayout() {
    super.performLayout();
    final height = size.height;
    if (_previousHeight == height) return;
    _previousHeight = height;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (attached) onChanged(height);
    });
  }
}

/// Desktop toolbar. When only glyphs fit, tooltips retain the labels.
/// Every action has a full 44 pt target, independent of the glyph size.
class KuteTopBarActions extends StatelessWidget {
  const KuteTopBarActions({
    super.key,
    required this.actions,
    required this.source,
    this.labels = true,
  });

  final List<KuteDockAction> actions;
  final String source;
  final bool labels;
  static const double height = 44;

  @override
  Widget build(BuildContext context) => Row(
        key: const ValueKey('kute-top-bar-actions'),
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) SizedBox(width: labels ? 6 : 2),
            _button(context, actions[i]),
          ],
        ],
      );

  Widget _button(BuildContext context, KuteDockAction action) {
    final foreground = context.colors.textPrimary;
    final button = _ActionTarget(
      action: action,
      source: source,
      sideFlow: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: height, minHeight: height),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: labels ? 12 : 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _icon(action, foreground, 20),
              if (labels) ...[
                const SizedBox(width: 6),
                Text(
                  action.label,
                  maxLines: 1,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 14,
                    fontWeight:
                        action.solid ? FontWeight.w600 : FontWeight.w500,
                    letterSpacing: -0.1,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    return labels ? button : Tooltip(message: action.label, child: button);
  }
}
