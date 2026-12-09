import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../domain/constants/prediction_copy.dart';

/// Soft rounded disclaimer banner stating this is an estimate, not a diagnosis.
class PredictionDisclaimerCard extends StatelessWidget {
  const PredictionDisclaimerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.gutterMd.w),
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(AppRadius.xl.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 20.sp,
            color: AppColors.primary,
          ),
          SizedBox(width: AppSpacing.gutterSm.w),
          Expanded(
            child: Text(
              PredictionCopy.disclaimerText,
              style: AppTextStyle.bodyMd.copyWith(color: AppColors.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
