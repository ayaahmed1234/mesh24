import '../../../auth/data/mock/auth_mock_data.dart';
import '../mock/profile_mock_data.dart';
import '../models/work_profile_model.dart';
import 'profile_remote_datasource.dart';

class ProfileMockDataSource implements ProfileRemoteDataSource {
  WorkProfileModel? _demoProfile = ProfileMockData.defaultProfile;
  WorkProfileModel? _customProfile;

  @override
  Future<WorkProfileModel?> getWorkProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return AuthMockData.isDemoUserSession ? _demoProfile : _customProfile;
  }

  @override
  Future<WorkProfileModel> saveWorkProfile(WorkProfileModel profile) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (AuthMockData.isDemoUserSession) {
      _demoProfile = profile;
    } else {
      _customProfile = profile;
    }
    return profile;
  }
}
