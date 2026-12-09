import '../../domain/entities/work_profile_entity.dart';

class WorkProfileModel extends WorkProfileEntity {
  const WorkProfileModel({
    required super.gender,
    required super.companyType,
    required super.jobLevel,
    required super.workHoursPerDay,
    required super.hasWfhSetup,
  });

  factory WorkProfileModel.fromEntity(WorkProfileEntity entity) {
    return WorkProfileModel(
      gender: entity.gender,
      companyType: entity.companyType,
      jobLevel: entity.jobLevel,
      workHoursPerDay: entity.workHoursPerDay,
      hasWfhSetup: entity.hasWfhSetup,
    );
  }

  factory WorkProfileModel.fromJson(Map<String, dynamic> json) {
    final genderValue = (json['gender'] as String? ?? 'female').toLowerCase();
    final companyValue = (json['company_type'] as String? ?? 'service')
        .toLowerCase();

    return WorkProfileModel(
      gender: genderValue == 'male' ? Gender.male : Gender.female,
      companyType: companyValue == 'product'
          ? CompanyType.product
          : CompanyType.service,
      jobLevel: json['job_level'] as int? ?? 2,
      workHoursPerDay: json['work_hours_per_day'] as int? ?? 7,
      hasWfhSetup: json['has_wfh_setup'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gender': gender.name,
      'company_type': companyType.name,
      'job_level': jobLevel,
      'work_hours_per_day': workHoursPerDay,
      'has_wfh_setup': hasWfhSetup,
    };
  }
}
