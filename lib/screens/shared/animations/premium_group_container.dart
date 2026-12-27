import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kute/theme/app_theme.dart';

class PremiumGroupContainer extends StatelessWidget {
  final Widget child;
  const PremiumGroupContainer({super.key, required this.child});

  static double get radius => 12.r;

  /// A flat group, including lists that paint the surface behind a sliver.
  static BoxDecoration decorationOf(BuildContext context) => BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: context.colors.borderSubtle, width: .5),
      );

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
