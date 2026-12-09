import '../../domain/entities/work_profile_entity.dart';
import '../models/work_profile_model.dart';

class ProfileMockData {
  ProfileMockData._();

  static const WorkProfileModel defaultProfile = WorkProfileModel(
    gender: Gender.female,
    companyType: CompanyType.service,
    jobLevel: 2,
    workHoursPerDay: 7,
    hasWfhSetup: true,
  );
}
