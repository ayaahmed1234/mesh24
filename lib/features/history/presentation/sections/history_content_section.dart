import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/error/error_copy.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_empty_state_widget.dart';
import '../../../prediction/domain/entities/prediction_entity.dart';
import '../../../prediction/presentation/cubit/prediction_cubit.dart';
import '../../../prediction/presentation/cubit/prediction_state.dart';
import '../../domain/entities/history_item_entity.dart';
import '../cubit/history_cubit.dart';
import '../cubit/history_state.dart';
import '../widgets/history_header.dart';
import '../widgets/history_list_item.dart';
import '../widgets/history_shimmer.dart';
import '../widgets/history_trend_chart.dart';

/// Connects [HistoryCubit] and [PredictionCubit] to the History UI.
class HistoryContentSection extends StatefulWidget {
  const HistoryContentSection({super.key});

  @override
  State<HistoryContentSection> createState() => _HistoryContentSectionState();
}

class _HistoryContentSectionState extends State<HistoryContentSection> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<HistoryCubit>().loadHistory();
    });
  }

  void _openResult(BuildContext context, HistoryItemEntity item) {
    final prediction =
        item.prediction ??
        PredictionEntity(
          id: item.id,
          burnRate: item.burnRate,
          level: BurnRateLevel.fromScore(item.burnRate),
          createdAt: item.recordedAt,
          shapFactors: const [],
        );

    context.pushNamed(
      AppRoutes.resultName,
      queryParameters: const {'from': 'history'},
      extra: prediction,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PredictionCubit, PredictionState>(
      listener: (context, state) {
        final historyCubit = context.read<HistoryCubit>();
        final historyState = historyCubit.state;

        if (state is PredictionSuccess) {
          final alreadyAtTop =
              historyState is HistorySuccess &&
              historyState.items.isNotEmpty &&
              historyState.items.first.id == state.prediction.id;
          if (!alreadyAtTop) {
            historyCubit.loadHistory();
          }
        } else if (state is PredictionEmpty && historyState is HistorySuccess) {
          historyCubit.loadHistory();
        }
      },
      child: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          if (state is HistoryInitial || state is HistoryLoading) {
            return const HistoryShimmer();
          }

          if (state is HistoryError) {
            return _HistoryErrorBody(
              errorType: state.errorType,
              onRetry: () => context.read<HistoryCubit>().loadHistory(),
            );
          }

          if (state is HistoryEmpty) {
            return _HistoryEmptyBody(
              onStartCheckIn: () =>
                  context.goNamed(AppRoutes.weeklyCheckInName),
            );
          }

          if (state is HistorySuccess) {
            if (state.items.isEmpty) {
              return _HistoryEmptyBody(
                onStartCheckIn: () =>
                    context.goNamed(AppRoutes.weeklyCheckInName),
              );
            }

            final items = List<HistoryItemEntity>.of(state.items)
              ..sort((a, b) => b.recordedAt.compareTo(a.recordedAt));

            return RefreshIndicator(
              color: AppColors.primary,
              backgroundColor: AppColors.surfaceCard,
              onRefresh: () => context.read<HistoryCubit>().loadHistory(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(AppSpacing.pageMargin.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const HistoryHeader(),
                    SizedBox(height: AppSpacing.gutterLg.h),
                    HistoryTrendChart(items: items),
                    SizedBox(height: AppSpacing.gutterLg.h),
                    for (final item in items) ...[
                      HistoryListItem(
                        item: item,
                        onTap: () => _openResult(context, item),
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: AppColors.outlineVariant,
                      ),
                    ],
                    SizedBox(height: AppSpacing.gutterLg.h),
                    const _HistoryPrivacyNote(),
                    SizedBox(height: AppSpacing.gutterMd.h),
                  ],
                ),
              ),
            );
          }

          return _HistoryEmptyBody(
            onStartCheckIn: () => context.goNamed(AppRoutes.weeklyCheckInName),
          );
        },
      ),
    );
  }
}

class _HistoryEmptyBody extends StatelessWidget {
  const _HistoryEmptyBody({required this.onStartCheckIn});

  final VoidCallback onStartCheckIn;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.pageMargin.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const HistoryHeader(),
          Expanded(
            child: AppEmptyStateWidget(
              icon: Icons.trending_up_rounded,
              title: 'Your first estimate\nis one check-in away',
              description:
                  'After each weekly check-in, your estimates will appear here.',
              primaryButtonLabel: 'Start check-in',
              onPrimaryPressed: onStartCheckIn,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryErrorBody extends StatelessWidget {
  const _HistoryErrorBody({
    required this.errorType,
    required this.onRetry,
  });

  final AppErrorType errorType;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.pageMargin.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const HistoryHeader(),
          Expanded(
            child: AppEmptyStateWidget(
              icon: ErrorCopy.iconForType(errorType),
              iconBackgroundColor: AppColors.increaseSoft,
              iconColor: AppColors.increase,
              title: ErrorCopy.titleFor(
                type: errorType,
                source: AppErrorSource.history,
              ),
              description: ErrorCopy.messageFor(
                type: errorType,
                source: AppErrorSource.history,
              ),
              primaryButtonLabel: ErrorCopy.tryAgainLabel,
              onPrimaryPressed: onRetry,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryPrivacyNote extends StatelessWidget {
  const _HistoryPrivacyNote();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.lock_outline_rounded,
          size: 16.sp,
          color: AppColors.onSurfaceVariant,
        ),
        SizedBox(width: AppSpacing.gutterSm.w),
        Text('Only you can see this history', style: AppTextStyle.labelSm),
      ],
    );
  }
}
