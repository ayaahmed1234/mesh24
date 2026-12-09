import 'package:equatable/equatable.dart';

/// Only Female and Male are supported per product requirements.
enum Gender {
  female('Female'),
  male('Male');

  const Gender(this.label);
  final String label;
}

enum CompanyType {
  service('Service'),
  product('Product');

  const CompanyType(this.label);
  final String label;
}

class WorkProfileEntity extends Equatable {
  const WorkProfileEntity({
    required this.gender,
    required this.companyType,
    required this.jobLevel,
    required this.workHoursPerDay,
    required this.hasWfhSetup,
  });

  final Gender gender;
  final CompanyType companyType;
  final int jobLevel;
  final int workHoursPerDay;
  final bool hasWfhSetup;

  WorkProfileEntity copyWith({
    Gender? gender,
    CompanyType? companyType,
    int? jobLevel,
    int? workHoursPerDay,
    bool? hasWfhSetup,
  }) {
    return WorkProfileEntity(
      gender: gender ?? this.gender,
      companyType: companyType ?? this.companyType,
      jobLevel: jobLevel ?? this.jobLevel,
      workHoursPerDay: workHoursPerDay ?? this.workHoursPerDay,
      hasWfhSetup: hasWfhSetup ?? this.hasWfhSetup,
    );
  }

  @override
  List<Object?> get props => [
    gender,
    companyType,
    jobLevel,
    workHoursPerDay,
    hasWfhSetup,
  ];
}
