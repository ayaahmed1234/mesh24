import '../models/work_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<WorkProfileModel?> getWorkProfile();

  Future<WorkProfileModel> saveWorkProfile(WorkProfileModel profile);
}
