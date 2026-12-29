import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/theme/app_theme.dart';

class PremiumGroupContainer extends StatelessWidget {
  final Widget child;
  const PremiumGroupContainer({super.key, required this.child});

  static double get radius => AppRadius.xl;

  /// Slivers and regular groups share the same fill and clipping radius.
  static BoxDecoration decorationOf(BuildContext context) =>
      AppDecorations.card(context, radius: radius);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: decorationOf(context),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: child,
      ),
    );
  }
}
