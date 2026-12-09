import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/app_empty_state_widget.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../prediction/domain/entities/prediction_entity.dart';
import '../../../prediction/presentation/cubit/prediction_cubit.dart';
import '../../../prediction/presentation/cubit/prediction_state.dart';
import '../cubit/check_in_cubit.dart';
import '../cubit/check_in_state.dart';
import '../widgets/burn_rate_summary_card.dart';
import '../widgets/home_check_in_card.dart';
import '../widgets/home_header.dart';
import '../widgets/home_stat_card.dart';

/// Home dashboard section connecting [AuthCubit], [PredictionCubit], and
/// [CheckInCubit] to pure UI widgets.
class HomeDashboardSection extends StatefulWidget {
  const HomeDashboardSection({super.key});

  @override
  State<HomeDashboardSection> createState() => _HomeDashboardSectionState();
}

class _HomeDashboardSectionState extends State<HomeDashboardSection> {
  String? _lastLocation;

  @override
  void initState() {
    super.initState();
    _lastLocation =
        AppRouter.router.routerDelegate.currentConfiguration.uri.path;
    AppRouter.router.routerDelegate.addListener(_onRouteChanged);
    _refreshDashboard();
  }

  @override
  void dispose() {
    AppRouter.router.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }

  void _onRouteChanged() {
    if (!mounted) return;
    final location =
        AppRouter.router.routerDelegate.currentConfiguration.uri.path;
    if (location == AppRoutes.home && _lastLocation != AppRoutes.home) {
      _refreshDashboard();
    }
    _lastLocation = location;
  }

  void _refreshDashboard() {
    context.read<CheckInCubit>().loadAvailability();
    context.read<PredictionCubit>().loadLatestPrediction();
  }

  String _formatDelta(double? delta) {
    if (delta == null) return '--';
    final prefix = delta >= 0 ? '+' : '';
    return '$prefix${delta.toStringAsFixed(2)}';
  }

  Color _deltaColor(double? delta) {
    if (delta == null) return AppColors.onSurfaceVariant;
    return delta >= 0 ? AppColors.increase : AppColors.decrease;
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state;
    final fullName = authState is AuthSuccess
        ? (authState.user?.fullName.trim() ?? '')
        : '';
    final displayName = fullName.isEmpty ? 'there' : fullName.split(' ').first;
    final initial = fullName.isEmpty ? 'M' : fullName[0].toUpperCase();
    final greeting = DateFormatter.greetingForHour(DateTime.now().hour);

    return MultiBlocListener(
      listeners: [
        BlocListener<CheckInCubit, CheckInState>(
          listener: (context, state) {
            if (state is CheckInError &&
                (ModalRoute.of(context)?.isCurrent ?? true)) {
              AppToast.showError(context, state.message);
            }
          },
        ),
        BlocListener<PredictionCubit, PredictionState>(
          listener: (context, state) {
            if (state is PredictionError &&
                (ModalRoute.of(context)?.isCurrent ?? true)) {
              AppToast.showError(context, state.message);
            }
          },
        ),
      ],
      child: SafeArea(
        child: BlocBuilder<CheckInCubit, CheckInState>(
          builder: (context, checkInState) {
            return BlocBuilder<PredictionCubit, PredictionState>(
              builder: (context, predictionState) {
                final isLoading =
                    checkInState is CheckInLoading ||
                    checkInState is CheckInInitial ||
                    predictionState is PredictionLoading ||
                    predictionState is PredictionInitial;

                if (isLoading) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.all(AppSpacing.pageMargin.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        HomeHeader(
                          greeting: greeting,
                          displayName: displayName,
                          initial: initial,
                          onAvatarTap: () =>
                              context.goNamed(AppRoutes.profileName),
                        ),
                        SizedBox(height: AppSpacing.gutterLg.h),
                        const AppShimmerCard(height: 170),
                        SizedBox(height: AppSpacing.gutterMd.h),
                        const AppShimmerCard(height: 100),
                        SizedBox(height: AppSpacing.gutterMd.h),
                        const AppShimmerCard(height: 60),
                      ],
                    ),
                  );
                }

                if (checkInState is CheckInError ||
                    predictionState is PredictionError) {
                  final errorMessage = checkInState is CheckInError
                      ? checkInState.message
                      : (predictionState as PredictionError).message;
                  return AppEmptyStateWidget(
                    icon: Icons.cloud_off_rounded,
                    title: 'Unable to load your dashboard',
                    description: errorMessage,
                    primaryButtonLabel: 'Try again',
                    onPrimaryPressed: _refreshDashboard,
                  );
                }

                final availability = checkInState is CheckInSuccess
                    ? checkInState.availability
                    : null;

                if (availability == null) {
                  return AppEmptyStateWidget(
                    icon: Icons.refresh_rounded,
                    title: 'Checking your weekly window',
                    description: 'Tap below to refresh your check-in status.',
                    primaryButtonLabel: 'Refresh',
                    onPrimaryPressed: _refreshDashboard,
                  );
                }

                final PredictionEntity? prediction =
                    predictionState is PredictionSuccess
                    ? predictionState.prediction
                    : null;

                final nextOpenLabel = availability.nextOpenDate != null
                    ? DateFormatter.monthDay(availability.nextOpenDate!)
                    : '';
                final nextStatValue =
                    availability.isOpen || availability.nextOpenDate == null
                    ? 'Open now'
                    : nextOpenLabel;

                return RefreshIndicator(
                  color: AppColors.primary,
                  backgroundColor: AppColors.surfaceCard,
                  onRefresh: () async => _refreshDashboard(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.pageMargin.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: AppSpacing.gutterLg.h),
                        HomeHeader(
                          greeting: greeting,
                          displayName: displayName,
                          initial: initial,
                          onAvatarTap: () =>
                              context.goNamed(AppRoutes.profileName),
                        ),
                        SizedBox(height: AppSpacing.gutterLg.h),
                        if (prediction != null) ...[
                          BurnRateSummaryCard(
                            burnRate: prediction.burnRate,
                            levelLabel: prediction.level.label,
                            subtitle: DateFormatter.relativeCheckInLabel(
                              prediction.createdAt,
                            ),
                          ),
                          SizedBox(height: AppSpacing.gutterMd.h),
                          Row(
                            children: [
                              Expanded(
                                child: HomeStatCard(
                                  label: 'Since last week',
                                  value: _formatDelta(
                                    prediction.deltaFromLastWeek,
                                  ),
                                  valueColor: _deltaColor(
                                    prediction.deltaFromLastWeek,
                                  ),
                                ),
                              ),
                              SizedBox(width: AppSpacing.gutterMd.w),
                              Expanded(
                                child: HomeStatCard(
                                  label: 'Next check-in',
                                  value: nextStatValue,
                                ),
                              ),
                            ],
                          ),
                        ] else ...[
                          FirstCheckInPromptCard(
                            onStartCheckIn: () =>
                                context.goNamed(AppRoutes.weeklyCheckInName),
                          ),
                        ],
                        if (prediction != null) ...[
                          SizedBox(height: AppSpacing.gutterLg.h),
                          HomeCheckInCard(
                            availability: availability,
                            nextOpenLabel: nextOpenLabel,
                            onStartCheckIn: () =>
                                context.goNamed(AppRoutes.weeklyCheckInName),
                            onViewResult: () =>
                                context.pushNamed(AppRoutes.resultName),
                          ),
                        ],
                        SizedBox(height: AppSpacing.gutterMd.h),
                        Text(
                          'A model estimate, not a medical diagnosis.',
                          textAlign: TextAlign.center,
                          style: AppTextStyle.labelSm,
                        ),
                        SizedBox(height: AppSpacing.gutterLg.h),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
