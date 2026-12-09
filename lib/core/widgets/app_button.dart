import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_style.dart';

enum AppButtonVariant { primary, outlined }

/// Pill-shaped button following steady_design_system.md (54px height, flat).
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.width,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final Widget? icon;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;
    final isPrimary = variant == AppButtonVariant.primary;

    final backgroundColor = isPrimary
        ? (isEnabled ? AppColors.primary : AppColors.navyMuted)
        : AppColors.surfaceCard;

    final foregroundColor = isPrimary
        ? (isEnabled ? AppColors.onPrimary : AppColors.onSurfaceVariant)
        : AppColors.primary;

    return SizedBox(
      width: width ?? double.infinity,
      height: 54.h,
      child: Material(
        color: backgroundColor,
        shape: StadiumBorder(
          side: isPrimary
              ? BorderSide.none
              : const BorderSide(color: AppColors.navyOutline, width: 1),
        ),
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          customBorder: const StadiumBorder(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.gutterLg.w),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 20.w,
                      height: 20.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          foregroundColor,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (icon != null) ...[
                          icon!,
                          SizedBox(width: AppSpacing.gutterSm.w),
                        ],
                        Text(
                          label,
                          style: AppTextStyle.labelLg.copyWith(
                            color: foregroundColor,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
