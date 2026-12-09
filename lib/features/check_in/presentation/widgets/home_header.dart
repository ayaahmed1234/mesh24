import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';

/// Pure header widget displaying greeting, user name, and initial avatar badge.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.greeting,
    required this.displayName,
    required this.initial,
  });

  final String greeting;
  final String displayName;
  final String initial;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: AppTextStyle.bodyMd),
              SizedBox(height: AppSpacing.gutterXs.h),
              Text(
                displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.displayLgMobile,
              ),
            ],
          ),
        ),
        SizedBox(width: AppSpacing.gutterMd.w),
        Container(
          width: 44.w,
          height: 44.w,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.accentSoft,
            shape: BoxShape.circle,
          ),
          child: Text(
            initial,
            style: AppTextStyle.titleMd.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
