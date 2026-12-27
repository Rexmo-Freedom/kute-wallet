// Shared wallet and portfolio empty state. A surface can supply a useful
// next step below the title. Otherwise Sal and the title stand alone.

import 'package:kute/screens/shared/sal_sprite.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:kute/screens/shared/kute_dog_rig.dart';
import 'package:kute/l10n/l10n.dart';
import 'package:kute/theme/app_theme.dart';

export 'package:kute/screens/shared/sal_sprite.dart' show SalIdleScene;

class NoActivityState extends StatelessWidget {
  /// Outer padding around the GIF + text block. Defaults to the Home
  /// activity-feed inset; Wealth can pass a roomier one when it stands in
  /// for the whole analytics section.
  final EdgeInsetsGeometry? padding;

  /// The headline; null is Home's "No activity yet".
  final String? title;

  /// The smaller Sal, headline and optional subtitle (the search sheet's
  /// compact sizes), for a state that sits under other content.
  final bool compact;

  /// See [KuteDogLoop.cycles]: null idles forever (Home); a tab a person
  /// may leave open settles on a calm frame.
  final int? cycles;

  /// Sal's size and the headline's, in design units, when a surface wants
  /// its own (the Portfolio screen's empty state under its strip: 96 and
  /// 15); null is the [compact] or full size.
  final double? salSize;
  final double? titleSize;

  final SalIdleScene scene;

  const NoActivityState(
      {super.key,
      this.scene = SalIdleScene.activity,
      this.padding,
      this.title,
      this.subtitle,
      this.compact = false,
      this.cycles,
      this.salSize,
      this.titleSize,
      this.titleWeight,
      this.subtitleSize,
      this.subtitleColor});

  /// The headline's weight; null is w800 at the default sizes and w600
  /// with a [titleSize].
  final FontWeight? titleWeight;

  /// The subtitle's size and colour; null is 14 in textTertiary.
  final double? subtitleSize;
  final Color? subtitleColor;

  /// Optional specific guidance for this screen.
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final size = salSize?.sp ?? (compact ? 92.sp : 120.sp);
    // Centred whatever the parent column's alignment (the Dollars tab's
    // starts its children at the left).
    return Padding(
      padding: padding ?? EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 8.h),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SalIdleDirector(
              key: ValueKey(scene),
              scene: scene,
              minGap: const Duration(seconds: 1),
              maxGap: const Duration(seconds: 3),
              size: size,
              fallback: SalSprite.sequence(
                first: 'body_sit_down',
                then: 'body_sit',
                size: size,
                fallback: KuteDogIdle(
                  size: size,
                  cycles: cycles,
                ),
              ),
            ),
            SizedBox(height: compact ? 12.h : 18.h),
            Text(
              title ?? context.l10n.ledgerActivityEmpty,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: titleSize?.sp ?? (compact ? 17.sp : 22.sp),
                fontWeight: titleWeight ??
                    (titleSize == null ? FontWeight.w800 : FontWeight.w600),
                letterSpacing: -0.5,
                height: 1.1,
              ),
            ),
            if (subtitle != null && subtitle!.isNotEmpty) ...[
              SizedBox(height: 8.h),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: subtitleColor ?? c.textTertiary,
                  fontSize: (subtitleSize ?? 14).sp,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.1,
                  height: 1.4,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
