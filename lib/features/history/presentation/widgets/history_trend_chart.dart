import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/history_item_entity.dart';

/// Flat trend chart card plotting weekly burn rate estimates chronologically.
class HistoryTrendChart extends StatelessWidget {
  const HistoryTrendChart({
    super.key,
    required this.items,
  });

  /// Items ordered newest-first; the chart plots up to the 6 most recent
  /// entries chronologically from left (oldest) to right (newest).
  final List<HistoryItemEntity> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final chronological = items.take(6).toList().reversed.toList();
    final scores = chronological
        .map((item) => item.burnRate.clamp(0.0, 1.0))
        .toList();

    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd.w,
        vertical: AppSpacing.gutterMd.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 132.h,
            width: double.infinity,
            child: CustomPaint(
              painter: _TrendChartPainter(scores: scores),
            ),
          ),
          SizedBox(height: AppSpacing.gutterSm.h),
          _TrendChartLabels(items: chronological),
        ],
      ),
    );
  }
}

class _TrendChartLabels extends StatelessWidget {
  const _TrendChartLabels({required this.items});

  final List<HistoryItemEntity> items;

  @override
  Widget build(BuildContext context) {
    if (items.length == 1) {
      return Center(
        child: Text(
          DateFormatter.historyDate(items.first.recordedAt),
          style: AppTextStyle.labelSm,
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.gutterXs.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final item in items)
            Flexible(
              child: Text(
                DateFormatter.historyDate(item.recordedAt),
                style: AppTextStyle.labelSm,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }
}

class _TrendChartPainter extends CustomPainter {
  const _TrendChartPainter({required this.scores});

  final List<double> scores;

  @override
  void paint(Canvas canvas, Size size) {
    if (scores.isEmpty) return;

    final horizontalInset = 18.w;
    final topInset = 12.h;
    final bottomInset = 10.h;
    final plotWidth = (size.width - horizontalInset * 2).clamp(1.0, size.width);
    final plotHeight =
        (size.height - topInset - bottomInset).clamp(1.0, size.height);
    final baselineY = topInset + plotHeight;

    final gridPaint = Paint()
      ..color = AppColors.outlineVariant
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = topInset + (plotHeight * i / 3);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final points = <Offset>[];
    if (scores.length == 1) {
      final y = baselineY - (scores.first * plotHeight);
      points.add(Offset(size.width / 2, y));
    } else {
      for (int i = 0; i < scores.length; i++) {
        final x = horizontalInset + (plotWidth * i / (scores.length - 1));
        final y = baselineY - (scores[i] * plotHeight);
        points.add(Offset(x, y));
      }
    }

    if (points.length >= 2) {
      final linePath = Path()..moveTo(points.first.dx, points.first.dy);
      for (int i = 0; i < points.length - 1; i++) {
        final p0 = points[i];
        final p1 = points[i + 1];
        final midX = (p0.dx + p1.dx) / 2;
        linePath.cubicTo(midX, p0.dy, midX, p1.dy, p1.dx, p1.dy);
      }

      final areaPath = Path.from(linePath)
        ..lineTo(points.last.dx, baselineY)
        ..lineTo(points.first.dx, baselineY)
        ..close();

      final areaPaint = Paint()
        ..color = AppColors.accentSoft.withValues(alpha: 0.65)
        ..style = PaintingStyle.fill;
      canvas.drawPath(areaPath, areaPaint);

      final linePaint = Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(linePath, linePaint);
    }

    for (int i = 0; i < points.length; i++) {
      final isLatest = i == points.length - 1;
      final radius = isLatest ? 5.5.r : 4.r;

      final fillPaint = Paint()
        ..color = isLatest ? AppColors.accent : AppColors.surfaceCard
        ..style = PaintingStyle.fill;
      final strokePaint = Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = isLatest ? 2.2 : 1.8;

      canvas.drawCircle(points[i], radius, fillPaint);
      canvas.drawCircle(points[i], radius, strokePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TrendChartPainter oldDelegate) {
    if (oldDelegate.scores.length != scores.length) return true;
    for (int i = 0; i < scores.length; i++) {
      if (oldDelegate.scores[i] != scores[i]) return true;
    }
    return false;
  }
}
