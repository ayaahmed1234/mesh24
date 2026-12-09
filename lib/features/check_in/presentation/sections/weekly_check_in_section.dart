import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_empty_state_widget.dart';
import '../../../../core/widgets/app_number_chips.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/app_slider.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../../../profile/presentation/cubit/profile_state.dart';
import '../cubit/check_in_cubit.dart';
import '../cubit/check_in_state.dart';
import '../widgets/check_in_info_note.dart';
import '../widgets/check_in_status_state.dart';

/// Weekly check-in section handling availability states (open, locked,
/// already submitted) and submitting the user's weekly inputs.
class WeeklyCheckInSection extends StatefulWidget {
  const WeeklyCheckInSection({super.key});

  @override
  State<WeeklyCheckInSection> createState() => _WeeklyCheckInSectionState();
}

class _WeeklyCheckInSectionState extends State<WeeklyCheckInSection> {
  int? _mentalFatigue;
  int? _resourceAllocation;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final checkInCubit = context.read<CheckInCubit>();
    if (checkInCubit.state is CheckInInitial) {
      checkInCubit.loadAvailability();
    }
    final profileCubit = context.read<ProfileCubit>();
    if (profileCubit.state is ProfileInitial) {
      profileCubit.loadProfile();
    }
  }

  void _submit() {
    final fatigue = _mentalFatigue;
    final allocation = _resourceAllocation;
    if (fatigue == null || allocation == null || _isSubmitting) return;

    setState(() => _isSubmitting = true);
    context.read<CheckInCubit>().submitCheckIn(
      mentalFatigue: fatigue,
      resourceAllocation: allocation,
    );
  }

  void _handleCheckInState(BuildContext context, CheckInState state) {
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;

    if (state is CheckInError) {
      if (_isSubmitting) {
        setState(() => _isSubmitting = false);
      }
      AppToast.showError(context, state.message);
      return;
    }

    if (state is CheckInSuccess &&
        _isSubmitting &&
        state.submittedCheckIn != null) {
      setState(() => _isSubmitting = false);
      context.pushNamed(
        AppRoutes.calculatingName,
        extra: state.submittedCheckIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileState = context.watch<ProfileCubit>().state;
    final workHours = profileState is ProfileSuccess
        ? profileState.profile.workHoursPerDay
        : AppConfig.defaultWorkHours;

    return BlocConsumer<CheckInCubit, CheckInState>(
      listener: _handleCheckInState,
      builder: (context, state) {
        final isInitialLoading =
            (state is CheckInLoading && !_isSubmitting) ||
            state is CheckInInitial;

        if (isInitialLoading) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.pageMargin.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AppShimmerCard(height: 76),
                SizedBox(height: AppSpacing.gutterMd.h),
                const AppShimmerCard(height: 190),
                SizedBox(height: AppSpacing.gutterMd.h),
                const AppShimmerCard(height: 170),
                SizedBox(height: AppSpacing.gutterLg.h),
                const AppShimmerCard(height: 54),
              ],
            ),
          );
        }

        if (state is CheckInError && !_isSubmitting) {
          return AppEmptyStateWidget(
            icon: Icons.cloud_off_rounded,
            title: 'Unable to load check-in',
            description: state.message,
            primaryButtonLabel: 'Try again',
            onPrimaryPressed: () =>
                context.read<CheckInCubit>().loadAvailability(),
          );
        }

        if (state is CheckInSuccess && !state.availability.isOpen && !_isSubmitting) {
          final nextOpen = state.availability.nextOpenDate;
          final nextOpenLabel = nextOpen != null
              ? DateFormatter.monthDay(nextOpen)
              : '';
          return CheckInStatusState(
            availability: state.availability,
            nextOpenLabel: nextOpenLabel,
            onViewResult: () => context.pushNamed(AppRoutes.resultName),
            onBackHome: () => context.goNamed(AppRoutes.homeName),
          );
        }

        final canSubmit =
            _mentalFatigue != null &&
            _resourceAllocation != null &&
            !_isSubmitting;

        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.pageMargin.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'How has your week felt?',
                  style: AppTextStyle.headlineMd,
                ),
                SizedBox(height: AppSpacing.gutterXs.h),
                Text(
                  'Set both values below to calculate your weekly burn rate estimate.',
                  style: AppTextStyle.bodyMd,
                ),
                SizedBox(height: AppSpacing.gutterLg.h),
                CheckInInfoNote(workHoursPerDay: workHours),
                SizedBox(height: AppSpacing.gutterMd.h),
                AppCard(
                  padding: EdgeInsets.all(AppSpacing.gutterLg.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Mental fatigue', style: AppTextStyle.titleMd),
                      SizedBox(height: AppSpacing.gutterXs.h),
                      Text(
                        _mentalFatigue == null
                            ? 'Move the slider to rate how drained you feel.'
                            : 'Your current fatigue rating for this week.',
                        style: AppTextStyle.bodyMd,
                      ),
                      SizedBox(height: AppSpacing.gutterMd.h),
                      AppSlider(
                        value:
                            _mentalFatigue ?? AppConfig.defaultMentalFatigue,
                        min: AppConfig.mentalFatigueMin,
                        max: AppConfig.mentalFatigueMax,
                        onChanged: (value) =>
                            setState(() => _mentalFatigue = value),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.gutterMd.h),
                AppCard(
                  padding: EdgeInsets.all(AppSpacing.gutterLg.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Resource allocation',
                        style: AppTextStyle.titleMd,
                      ),
                      SizedBox(height: AppSpacing.gutterXs.h),
                      Text(
                        'Number of projects or tasks on your plate this week.',
                        style: AppTextStyle.bodyMd,
                      ),
                      SizedBox(height: AppSpacing.gutterMd.h),
                      AppNumberChips(
                        selectedValue: _resourceAllocation,
                        min: AppConfig.resourceAllocationMin,
                        max: AppConfig.resourceAllocationMax,
                        chipsPerRow: AppConfig.resourceAllocationChipsPerRow,
                        lowLabel: 'Light load',
                        highLabel: 'Heavy load',
                        onSelected: (value) =>
                            setState(() => _resourceAllocation = value),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.gutterLg.h),
                AppButton(
                  label: 'See my estimate',
                  isLoading: _isSubmitting,
                  onPressed: canSubmit ? _submit : null,
                ),
                SizedBox(height: AppSpacing.gutterMd.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
