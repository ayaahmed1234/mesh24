import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../prediction/domain/entities/prediction_entity.dart';
import '../../domain/entities/history_item_entity.dart';

/// Single row representing a past weekly burn rate estimate.
class HistoryListItem extends StatelessWidget {
  const HistoryListItem({
    super.key,
    required this.item,
    required this.onTap,
  });

  final HistoryItemEntity item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final level = BurnRateLevel.fromScore(item.burnRate);
    final dateLabel = DateFormatter.historyDate(item.recordedAt);
    final factorText = item.topFactor.trim().isNotEmpty
        ? 'Top factor: ${item.topFactor}'
        : 'Model estimate';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.gutterMd.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateLabel,
                    style: AppTextStyle.labelLg,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSpacing.gutterXs.h),
                  Text(
                    factorText,
                    style: AppTextStyle.bodyMd,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.gutterSm.w),
            _HistoryLevelBadge(level: level),
            SizedBox(width: AppSpacing.gutterMd.w),
            Text(
              item.burnRate.toStringAsFixed(2),
              style: AppTextStyle.titleMd,
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryLevelBadge extends StatelessWidget {
  const _HistoryLevelBadge({required this.level});

  final BurnRateLevel level;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    final Color textColor;

    switch (level) {
      case BurnRateLevel.low:
        backgroundColor = AppColors.decrease;
        textColor = AppColors.onDecrease;
      case BurnRateLevel.moderate:
        backgroundColor = AppColors.accentSoft;
        textColor = AppColors.primary;
      case BurnRateLevel.high:
        backgroundColor = AppColors.primary;
        textColor = AppColors.surfaceWhite;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd.w,
        vertical: AppSpacing.gutterXs.h,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.full.r),
      ),
      child: Text(
        level.label,
        style: AppTextStyle.labelSm.copyWith(
          color: textColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
