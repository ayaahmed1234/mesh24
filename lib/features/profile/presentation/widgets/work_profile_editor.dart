import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_number_chips.dart';
import '../../domain/constants/profile_copy.dart';
import '../../domain/entities/work_profile_entity.dart';
import 'pill_toggle_selector.dart';
import 'wfh_setup_card.dart';
import 'work_hours_stepper.dart';

/// Editable work profile form reusing the Work profile input widgets.
class WorkProfileEditor extends StatelessWidget {
  const WorkProfileEditor({
    super.key,
    required this.gender,
    required this.companyType,
    required this.jobLevel,
    required this.workHoursPerDay,
    required this.hasWfhSetup,
    required this.canSave,
    required this.isSaving,
    required this.onGenderChanged,
    required this.onCompanyTypeChanged,
    required this.onJobLevelChanged,
    required this.onWorkHoursChanged,
    required this.onWfhChanged,
    required this.onSave,
  });

  final Gender gender;
  final CompanyType companyType;
  final int jobLevel;
  final int workHoursPerDay;
  final bool hasWfhSetup;
  final bool canSave;
  final bool isSaving;
  final ValueChanged<Gender> onGenderChanged;
  final ValueChanged<CompanyType> onCompanyTypeChanged;
  final ValueChanged<int> onJobLevelChanged;
  final ValueChanged<int> onWorkHoursChanged;
  final ValueChanged<bool> onWfhChanged;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Gender',
          style: AppTextStyle.labelMd.copyWith(color: AppColors.onSurface),
        ),
        SizedBox(height: AppSpacing.gutterSm.h),
        PillToggleSelector<Gender>(
          options: Gender.values
              .map((g) => PillToggleOption(value: g, label: g.label))
              .toList(),
          selectedValue: gender,
          onSelected: onGenderChanged,
          style: PillToggleStyle.separated,
        ),
        SizedBox(height: AppSpacing.gutterMd.h),
        Text(
          'Company type',
          style: AppTextStyle.labelMd.copyWith(color: AppColors.onSurface),
        ),
        SizedBox(height: AppSpacing.gutterSm.h),
        PillToggleSelector<CompanyType>(
          options: CompanyType.values
              .map((c) => PillToggleOption(value: c, label: c.label))
              .toList(),
          selectedValue: companyType,
          onSelected: onCompanyTypeChanged,
          style: PillToggleStyle.segmented,
        ),
        SizedBox(height: AppSpacing.gutterMd.h),
        Text(
          'Job level',
          style: AppTextStyle.labelMd.copyWith(color: AppColors.onSurface),
        ),
        SizedBox(height: AppSpacing.gutterSm.h),
        AppNumberChips(
          min: AppConfig.jobLevelMin,
          max: AppConfig.jobLevelMax,
          selectedValue: jobLevel,
          onSelected: onJobLevelChanged,
        ),
        SizedBox(height: AppSpacing.gutterMd.h),
        Text(
          'Work hours per day',
          style: AppTextStyle.labelMd.copyWith(color: AppColors.onSurface),
        ),
        SizedBox(height: AppSpacing.gutterSm.h),
        WorkHoursStepper(
          value: workHoursPerDay,
          min: AppConfig.workHoursMin,
          max: AppConfig.workHoursMax,
          onChanged: onWorkHoursChanged,
        ),
        SizedBox(height: AppSpacing.gutterMd.h),
        WfhSetupCard(
          value: hasWfhSetup,
          onChanged: onWfhChanged,
        ),
        SizedBox(height: AppSpacing.gutterLg.h),
        AppButton(
          label: ProfileCopy.saveChangesLabel,
          isLoading: isSaving,
          onPressed: canSave ? onSave : null,
        ),
      ],
    );
  }
}
