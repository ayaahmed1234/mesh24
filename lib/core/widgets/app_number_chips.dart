import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_style.dart';

/// Selectable number chips (default 1 to 10, configurable for e.g. 0 to 5).
class AppNumberChips extends StatelessWidget {
  const AppNumberChips({
    super.key,
    required this.selectedValue,
    required this.onSelected,
    this.min = 1,
    this.max = 10,
    this.lowLabel,
    this.highLabel,
  });

  final int? selectedValue;
  final ValueChanged<int> onSelected;
  final int min;
  final int max;
  final String? lowLabel;
  final String? highLabel;

  @override
  Widget build(BuildContext context) {
    final values = List<int>.generate(max - min + 1, (index) => min + index);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: AppSpacing.gutterSm.w,
          runSpacing: AppSpacing.gutterSm.h,
          alignment: WrapAlignment.spaceBetween,
          children: values.map((value) {
            final isSelected = selectedValue == value;
            return GestureDetector(
              onTap: () => onSelected(value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
                width: 34.w,
                height: 34.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surfaceCard,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.outlineVariant,
                    width: 1,
                  ),
                ),
                child: Text(
                  '$value',
                  style: AppTextStyle.labelSm.copyWith(
                    color: isSelected
                        ? AppColors.onPrimary
                        : AppColors.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        if (lowLabel != null || highLabel != null) ...[
          SizedBox(height: AppSpacing.gutterSm.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(lowLabel ?? '', style: AppTextStyle.labelSm),
              Text(highLabel ?? '', style: AppTextStyle.labelSm),
            ],
          ),
        ],
      ],
    );
  }
}
