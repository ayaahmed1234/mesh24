import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/error/error_copy.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/utils/app_validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_number_chips.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../domain/constants/profile_copy.dart';
import '../../domain/entities/work_profile_entity.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import '../widgets/pill_toggle_selector.dart';
import '../widgets/wfh_setup_card.dart';
import '../widgets/work_hours_stepper.dart';

/// Work profile form section wired to [ProfileCubit] for loading, validating,
/// and saving the employee's baseline work details.
class WorkProfileFormSection extends StatefulWidget {
  const WorkProfileFormSection({super.key});

  @override
  State<WorkProfileFormSection> createState() => _WorkProfileFormSectionState();
}

class _WorkProfileFormSectionState extends State<WorkProfileFormSection> {
  Gender _gender = Gender.female;
  CompanyType _companyType = CompanyType.service;
  int _jobLevel = AppConfig.defaultJobLevel;
  int _workHoursPerDay = AppConfig.defaultWorkHours;
  bool _hasWfhSetup = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProfileCubit>();
    final currentState = cubit.state;
    if (currentState is ProfileSuccess) {
      _applyProfile(currentState.profile);
    } else if (currentState is ProfileInitial) {
      cubit.loadProfile();
    }
  }

  void _applyProfile(WorkProfileEntity profile) {
    _gender = profile.gender;
    _companyType = profile.companyType;
    _jobLevel = profile.jobLevel.clamp(
      AppConfig.jobLevelMin,
      AppConfig.jobLevelMax,
    );
    _workHoursPerDay = profile.workHoursPerDay.clamp(
      AppConfig.workHoursMin,
      AppConfig.workHoursMax,
    );
    _hasWfhSetup = profile.hasWfhSetup;
  }

  void _submit() {
    final jobLevelError = AppValidators.jobLevel(_jobLevel);
    if (jobLevelError != null) {
      AppToast.showError(context, jobLevelError);
      return;
    }

    final workHoursError = AppValidators.workHours(_workHoursPerDay);
    if (workHoursError != null) {
      AppToast.showError(context, workHoursError);
      return;
    }

    _isSaving = true;
    context.read<ProfileCubit>().saveProfile(
      WorkProfileEntity(
        gender: _gender,
        companyType: _companyType,
        jobLevel: _jobLevel,
        workHoursPerDay: _workHoursPerDay,
        hasWfhSetup: _hasWfhSetup,
      ),
    );
  }

  void _handleProfileState(BuildContext context, ProfileState state) {
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;

    if (state is ProfileError) {
      final wasSaving = _isSaving;
      _isSaving = false;
      AppToast.showError(
        context,
        wasSaving
            ? ProfileCopy.saveErrorMessage
            : ErrorCopy.messageFor(
                type: state.errorType,
                source: AppErrorSource.profile,
              ),
      );
      return;
    }

    if (state is ProfileSuccess) {
      if (_isSaving) {
        _isSaving = false;
        context.goNamed(AppRoutes.homeName);
      } else {
        setState(() => _applyProfile(state.profile));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: _handleProfileState,
      builder: (context, state) {
        final isInitialLoading = state is ProfileLoading && !_isSaving;
        final isSaveLoading = state is ProfileLoading && _isSaving;

        if (isInitialLoading) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.pageMargin.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: AppSpacing.gutterLg.h),
                  const AppShimmerCard(height: 80),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  const AppShimmerCard(height: 120),
                  SizedBox(height: AppSpacing.gutterMd.h),
                  const AppShimmerCard(height: 120),
                ],
              ),
            ),
          );
        }

        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.pageMargin.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppSpacing.gutterLg.h),
                Text(
                  'Tell us about\nyour work',
                  style: AppTextStyle.displayLgMobile,
                ),
                SizedBox(height: AppSpacing.gutterSm.h),
                Text(
                  "You'll only do this once. You can edit it any time.",
                  style: AppTextStyle.bodyMd,
                ),
                SizedBox(height: AppSpacing.gutterLg.h),
                Text(
                  'Gender',
                  style: AppTextStyle.labelMd.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                SizedBox(height: AppSpacing.gutterSm.h),
                PillToggleSelector<Gender>(
                  options: Gender.values
                      .map((g) => PillToggleOption(value: g, label: g.label))
                      .toList(),
                  selectedValue: _gender,
                  onSelected: (value) => setState(() => _gender = value),
                  style: PillToggleStyle.separated,
                ),
                SizedBox(height: AppSpacing.gutterXs.h),
                Text(
                  'Used only to improve your prediction.',
                  style: AppTextStyle.labelSm,
                ),
                SizedBox(height: AppSpacing.gutterLg.h),
                Text(
                  'Company type',
                  style: AppTextStyle.labelMd.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                SizedBox(height: AppSpacing.gutterSm.h),
                PillToggleSelector<CompanyType>(
                  options: CompanyType.values
                      .map((c) => PillToggleOption(value: c, label: c.label))
                      .toList(),
                  selectedValue: _companyType,
                  onSelected: (value) => setState(() => _companyType = value),
                  style: PillToggleStyle.segmented,
                ),
                SizedBox(height: AppSpacing.gutterLg.h),
                Text(
                  'Job level',
                  style: AppTextStyle.labelMd.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                SizedBox(height: AppSpacing.gutterSm.h),
                AppNumberChips(
                  min: AppConfig.jobLevelMin,
                  max: AppConfig.jobLevelMax,
                  selectedValue: _jobLevel,
                  onSelected: (value) => setState(() => _jobLevel = value),
                ),
                SizedBox(height: AppSpacing.gutterLg.h),
                Text(
                  'Work hours per day',
                  style: AppTextStyle.labelMd.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                SizedBox(height: AppSpacing.gutterSm.h),
                WorkHoursStepper(
                  value: _workHoursPerDay,
                  min: AppConfig.workHoursMin,
                  max: AppConfig.workHoursMax,
                  onChanged: (value) =>
                      setState(() => _workHoursPerDay = value),
                ),
                SizedBox(height: AppSpacing.gutterMd.h),
                WfhSetupCard(
                  value: _hasWfhSetup,
                  onChanged: (value) => setState(() => _hasWfhSetup = value),
                ),
                SizedBox(height: AppSpacing.gutterXl.h),
                AppButton(
                  label: 'Save profile',
                  isLoading: isSaveLoading,
                  onPressed: _submit,
                ),
                SizedBox(height: AppSpacing.gutterLg.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
