// lib/screens/search/components/search_composer.dart
//
// THE SAL SHEET'S COMPOSER (founder, 31 October 2026: "it must be and look much
// better", then flat: no boxed input; 2 November 2026, after a filled field was
// tried: "I liked the previous one better ... same design, just make it look
// better"): one plain LINE pinned at the TOP of the search sheet, under the
// drag handle. Sal's `search` clip at 32 on the left, centred on the text, the
// text at 18 sp, the hint ("Search or Manage with AI", narrowed to the venue)
// in textSecondary so it reads as something to tap, a hairline in the border
// colour under the whole line, and the circular send arrow at the right that
// scales in only once there is text. The hint is never cut: the arrow's slot
// is closed while the line is empty, and a hint longer than the line (the
// venue hints in the longer languages) shrinks to fit it
// ([KuteSearchComposer.fittedHintStyle]). A tap anywhere on the line focuses
// it. The sheet's content scrolls under it. [scope] (the "All ⌄" chip while
// there is a query) sits before the arrow. The floating pill MORPHS into this
// line (search_morph.dart): its fill and hairline fade to the bare line as it
// travels, so the two read as one object. With Sal off (the AI kill switch) it
// is a plain search field with a clear ✕.
//
// THE SENDS' RECIPIENT FIELD IS THIS LINE TOO (founder, 8 November 2026: "the
// search bar should be like the ai search bar"; send_recipient_step.dart,
// SendRecipientSearchField): [trailing] holds Paste, Scan and the clear in the
// arrow's place, and [recipientEntry] takes an address, never prose: Done on
// the keyboard, nothing that rewrites what is typed or pasted, two lines for a
// long address.
//
// [KuteSearchComposer.decoration] and the sizes here are what the morph
// draws its end state with; change them in one place.
//
// THE DESKTOP TOP BAR'S FIELD ([KuteSearchFieldLine]; founder, 9 December
// 2026: "the button itself seems like I'm going to write and I don't
// actually"): the bar's search field has ONE look, at rest in the bar
// (kute_shell_bar.dart, KuteTopSearchField) and while it is typed in (the
// attached search panel's composer, unified_search_screen.dart, laid
// exactly over the bar's). Both are this widget, so the outline, the
// search icon, the words and Sal's face stand on the same pixels: with a
// [KuteSearchFieldLine.controller] the words are the placeholder under a
// text field of the same type, which the caret and the first letter take
// the place of.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kute/helpers/kute_dog_asset.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/screens/shared/sal_sprite.dart';
import 'package:kute/theme/app_theme.dart';

class KuteSearchComposer extends StatelessWidget {
  const KuteSearchComposer({
    super.key,
    required this.controller,
    required this.onSubmit,
    this.focusNode,
    this.onChanged,
    this.aiEnabled = true,
    this.hint,
    this.sendLabel,
    this.scope,
    this.trailing,
    this.recipientEntry = false,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final VoidCallback onSubmit;
  final bool aiEnabled;

  /// Null: "Search or Manage with AI" with Sal, the wallet search hint
  /// without.
  final String? hint;
  final String? sendLabel;

  /// The scope chip at the right of the line ("All ⌄"), only with a query.
  final Widget? scope;

  /// In the send arrow's place at the right of the line, when given.
  final Widget? trailing;

  /// The line takes a recipient (a name, an address, an invoice), never
  /// prose; see the file header.
  final bool recipientEntry;
  final bool autofocus;

  /// The line's height (the hairline included).
  static const double height = 56;

  /// Sal's size at the left.
  static const double spriteSize = 32;

  /// The line's inset from the sheet's edges.
  static double gutter(BuildContext context) => 16.w;

  /// The space before Sal: none, he starts the line.
  static double leading(BuildContext context) => 0;

  /// The space between Sal and the text.
  static double gap(BuildContext context) => 12.w;

  /// The send arrow and the space before it; the slot is closed while the
  /// line is empty, so the hint has the whole line.
  static const double sendSize = 36;
  static double sendSlot(BuildContext context) => 8.w + sendSize;

  /// The hairline under the line: thin, but present enough to read as an
  /// input.
  static const double hairline = 0.8;

  /// The line's surface: nothing but the hairline under it; the morph
  /// lands on exactly this.
  static BoxDecoration decoration(BuildContext context) => BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.border, width: hairline),
        ),
      );

  /// The text's style, 18 sp.
  static TextStyle textStyle(BuildContext context) => TextStyle(
        color: context.colors.textPrimary,
        fontSize: 18.sp,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.4,
      );

  /// The hint's style (the pill's label settles into it): the text's
  /// size in textSecondary.
  static TextStyle hintStyle(BuildContext context) =>
      textStyle(context).copyWith(color: context.colors.textSecondary);

  /// How wide the hint may run in a line [lineWidth] wide: Sal and the
  /// gap before it; the arrow's slot is closed while the hint shows.
  static double hintWidth(BuildContext context, double lineWidth) =>
      math.max(0.0, lineWidth - leading(context) - spriteSize - gap(context));

  /// [hintStyle], shrunk just enough for [hint] to sit on one line
  /// [maxWidth] wide: the hint is never cut.
  static TextStyle fittedHintStyle(
      BuildContext context, String hint, double maxWidth) {
    final style = hintStyle(context);
    if (!maxWidth.isFinite || maxWidth <= 0) return style;
    final painter = TextPainter(
      text: TextSpan(
          text: hint,
          style: Theme.of(context).textTheme.bodyLarge?.merge(style) ?? style),
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      textScaler: MediaQuery.maybeTextScalerOf(context) ?? TextScaler.noScaling,
      maxLines: 1,
    )..layout();
    final needed = painter.width;
    painter.dispose();
    // A hair of room so rounding never wraps or clips the last glyph.
    final room = maxWidth - 2;
    if (needed <= room) return style;
    final scale = room / needed;
    return style.copyWith(
      fontSize: style.fontSize! * scale,
      letterSpacing: (style.letterSpacing ?? 0) * scale,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final hintText = hint ??
        (aiEnabled
            ? context.l10n.searchOrManageAi
            : context.l10n.searchYourWallet);
    // The line itself is the root (no gutters here): the sheet insets it,
    // and the morph measures this box. A tap on Sal or around the text
    // focuses the field too.
    final line = Container(
      height: height,
      decoration: decoration(context),
      padding: EdgeInsets.only(left: leading(context)),
      child: Row(
        children: [
          if (aiEnabled)
            SalSprite(
              clip: 'search',
              size: spriteSize,
              fallback: SvgPicture.asset(kuteDogAsset(context),
                  width: spriteSize, height: spriteSize),
            )
          else
            SizedBox(
              width: spriteSize,
              child: Icon(Icons.search_rounded,
                  size: 24, color: c.textSecondary),
            ),
          SizedBox(width: gap(context)),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) => TextField(
                controller: controller,
                focusNode: focusNode,
                autofocus: autofocus,
                onChanged: onChanged,
                onSubmitted: (_) => onSubmit(),
                textInputAction: recipientEntry
                    ? TextInputAction.done
                    : aiEnabled
                        ? TextInputAction.send
                        : TextInputAction.search,
                autocorrect: false,
                keyboardType: TextInputType.text,
                enableSuggestions: !recipientEntry,
                smartDashesType:
                    recipientEntry ? SmartDashesType.disabled : null,
                smartQuotesType:
                    recipientEntry ? SmartQuotesType.disabled : null,
                maxLines: recipientEntry ? 2 : 1,
                minLines: 1,
                scrollPadding: recipientEntry
                    ? EdgeInsets.only(bottom: 120.h)
                    : const EdgeInsets.all(20),
                textAlignVertical: TextAlignVertical.center,
                style: textStyle(context),
                cursorColor: c.accent,
                decoration: InputDecoration(
                  isDense: true,
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: hintText,
                  hintMaxLines: 1,
                  hintStyle:
                      fittedHintStyle(context, hintText, constraints.maxWidth),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
          if (scope != null) ...[
            SizedBox(width: 8.w),
            scope!,
          ],
          // Only the button follows the text: typing never rebuilds the
          // sheet around the composer.
          trailing ??
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) =>
                    _trailing(context, value.text.trim().isNotEmpty),
              ),
        ],
      ),
    );
    final node = focusNode;
    if (node == null) return line;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: node.requestFocus,
      child: line,
    );
  }

  Widget _trailing(BuildContext context, bool hasText) {
    final c = context.colors;
    if (!aiEnabled) {
      if (!hasText) return const SizedBox.shrink();
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          controller.clear();
          onChanged?.call('');
        },
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(Icons.close_rounded, size: 20, color: c.textTertiary),
        ),
      );
    }
    // The slot opens as the arrow scales in, so while the line is empty
    // the hint has all of it.
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      width: hasText ? sendSlot(context) : 0,
      height: sendSize,
      alignment: Alignment.centerRight,
      child: OverflowBox(
        alignment: Alignment.centerRight,
        minWidth: sendSize,
        maxWidth: sendSize,
        child: Semantics(
          button: true,
          enabled: hasText,
          label: sendLabel ?? context.l10n.salSendQuestion,
          child: AnimatedScale(
            scale: hasText ? 1 : 0,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            child: GestureDetector(
              // Haptics belong to the caller ([onSubmit]), which also runs
              // from the keyboard's action key.
              onTap: hasText ? onSubmit : null,
              child: Container(
                width: sendSize,
                height: sendSize,
                decoration: BoxDecoration(
                  color: context.ctaFill,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_upward_rounded,
                    size: 20, color: context.ctaOnColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The desktop top bar's search field: at rest a button that reads as the
/// app's input (the bar's outlined buttons' height, pill radius, surface
/// and thin border), with a [controller] the same field typed in (see the
/// file header). [label] is its words: what the button says, and the
/// placeholder while nothing is typed.
class KuteSearchFieldLine extends StatelessWidget {
  const KuteSearchFieldLine({
    super.key,
    required this.label,
    required this.height,
    this.surfaceKey,
    this.clip = 'search',
    this.focused = false,
    this.onTap,
    this.onFocusChange,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onSubmit,
    this.autofocus = false,
    this.aiEnabled = true,
    this.sendLabel,
    this.scope,
  });

  final String label;
  final double height;

  /// On the field's surface (tests find the field by it).
  final Key? surfaceKey;

  /// Sal's clip at the field's end.
  final String clip;

  /// The keyboard is on it: the app's focused border.
  final bool focused;

  /// At rest: what a click does, and the keyboard focus coming and going.
  final VoidCallback? onTap;
  final ValueChanged<bool>? onFocusChange;

  /// Typed in: the composer's own controller, node and callbacks.
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmit;
  final bool autofocus;
  final bool aiEnabled;
  final String? sendLabel;

  /// The scope chip ("All ⌄") before the send arrow, only with a query.
  final Widget? scope;

  /// The search icon's inset, its size and the gap to the words.
  static const double iconInset = 14;
  static const double iconSize = 18;
  static const double iconGap = 8;

  /// Sal's face at the end, and its inset from the edge.
  static const double salSize = 20;
  static const double salInset = 10;

  /// The send arrow in the field (the composer line's, smaller).
  static const double sendSize = 28;

  /// The field's fill: white in light mode, the surface in dark.
  static Color fill(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light
          ? Colors.white
          : context.colors.surface;

  /// The field's outline: a pill with the bar's thin border, the app's
  /// focused border when [focused].
  static ShapeBorder shape(BuildContext context, double height,
      {bool focused = false}) {
    final c = context.colors;
    final isLight = Theme.of(context).brightness == Brightness.light;
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(height / 2),
      side: focused
          ? BorderSide(color: c.borderFocused, width: 1.5)
          : BorderSide(
              color: isLight ? c.border : c.borderSubtle,
              width: isLight ? 1.0 : 0.5),
    );
  }

  /// The words' style (the placeholder's; what is typed wears the same
  /// type in the text colour).
  static TextStyle labelStyle(BuildContext context) =>
      TextStyle(color: context.colors.textSecondary, fontSize: 13.5);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final controller = this.controller;
    final words = Text(
      label,
      key: const ValueKey('kute-search-field-words'),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: labelStyle(context),
    );
    final row = SizedBox(
      height: height,
      child: Row(
        children: [
          const SizedBox(width: iconInset),
          Icon(Icons.search_rounded, size: iconSize, color: c.textSecondary),
          const SizedBox(width: iconGap),
          Expanded(
            child: controller == null ? words : _input(context, words),
          ),
          if (controller != null) ...[
            if (scope != null) ...[const SizedBox(width: 8), scope!],
            // Only the arrow follows the text: typing never rebuilds the
            // panel around the field.
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, _) =>
                  _trailing(context, value.text.trim().isNotEmpty),
            ),
          ],
          // Sal's mark: the way into the AI, at the buttons' icon size.
          Padding(
            padding: const EdgeInsets.only(right: salInset),
            child: SalSprite(
              key: const ValueKey('kute-top-search-sal'),
              clip: clip,
              size: salSize,
              fallback: Icon(Icons.auto_awesome_rounded,
                  size: 16, color: c.textSecondary),
            ),
          ),
        ],
      ),
    );
    final node = focusNode;
    return Material(
      key: surfaceKey,
      color: fill(context),
      shape: shape(context, height, focused: focused),
      clipBehavior: Clip.antiAlias,
      child: controller == null
          ? InkWell(onTap: onTap, onFocusChange: onFocusChange, child: row)
          // A tap anywhere on the field puts the caret in it.
          : GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: node?.requestFocus,
              child: row,
            ),
    );
  }

  /// The words' place while the field is typed in: the placeholder (the
  /// very same words, where they rest) until there is text, under a text
  /// field of the same type, so the caret stands at the words' start and
  /// the first letter is written there.
  Widget _input(BuildContext context, Widget words) {
    final c = context.colors;
    final controller = this.controller!;
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, child) =>
              value.text.isEmpty ? child! : const SizedBox.shrink(),
          child: words,
        ),
        TextField(
          controller: controller,
          focusNode: focusNode,
          autofocus: autofocus,
          onChanged: onChanged,
          onSubmitted: (_) => onSubmit?.call(),
          textInputAction:
              aiEnabled ? TextInputAction.send : TextInputAction.search,
          autocorrect: false,
          keyboardType: TextInputType.text,
          maxLines: 1,
          // The placeholder's own resolved type, in the text colour.
          style: DefaultTextStyle.of(context)
              .style
              .merge(labelStyle(context))
              .copyWith(color: c.textPrimary),
          cursorColor: c.accent,
          decoration: const InputDecoration(
            isDense: true,
            isCollapsed: true,
            border: InputBorder.none,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  /// The send arrow, scaling in before Sal's face once there is text; with
  /// Sal off the clear ✕ in its place.
  Widget _trailing(BuildContext context, bool hasText) {
    final c = context.colors;
    final controller = this.controller!;
    if (!aiEnabled) {
      if (!hasText) return const SizedBox.shrink();
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          controller.clear();
          onChanged?.call('');
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Icon(Icons.close_rounded, size: 18, color: c.textTertiary),
        ),
      );
    }
    // The slot opens as the arrow scales in (closed while the field is
    // empty, so the words have the room they have at rest); its whole
    // height takes the tap.
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      width: hasText ? sendSize + 16 : 0,
      height: height,
      alignment: Alignment.center,
      child: OverflowBox(
        minWidth: sendSize + 16,
        maxWidth: sendSize + 16,
        child: Semantics(
          button: true,
          enabled: hasText,
          label: sendLabel ?? context.l10n.salSendQuestion,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            // Haptics belong to the caller ([onSubmit]), which also runs
            // from the keyboard's action key.
            onTap: hasText ? onSubmit : null,
            child: Center(
              child: AnimatedScale(
                scale: hasText ? 1 : 0,
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
                child: Container(
                  width: sendSize,
                  height: sendSize,
                  decoration: BoxDecoration(
                    color: context.ctaFill,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_upward_rounded,
                      size: 16, color: context.ctaOnColor),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
