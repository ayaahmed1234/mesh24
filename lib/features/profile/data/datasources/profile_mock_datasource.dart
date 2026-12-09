import '../mock/profile_mock_data.dart';
import '../models/work_profile_model.dart';
import 'profile_remote_datasource.dart';

class ProfileMockDataSource implements ProfileRemoteDataSource {
  WorkProfileModel? _profile = ProfileMockData.defaultProfile;

  @override
  Future<WorkProfileModel?> getWorkProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return _profile;
  }

  @override
  Future<WorkProfileModel> saveWorkProfile(WorkProfileModel profile) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    _profile = profile;
    return _profile!;
  }
}
