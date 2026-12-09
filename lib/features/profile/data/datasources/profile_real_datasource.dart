import '../../../../core/api/api_consumer.dart';
import '../models/work_profile_model.dart';
import 'profile_remote_datasource.dart';

/// Stub for real backend profile endpoints.
class ProfileRealDataSource implements ProfileRemoteDataSource {
  const ProfileRealDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  @override
  Future<WorkProfileModel?> getWorkProfile() async {
    final data = await _apiConsumer.get('/profile/work');
    if (data == null) return null;
    return WorkProfileModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<WorkProfileModel> saveWorkProfile(WorkProfileModel profile) async {
    final data = await _apiConsumer.put(
      '/profile/work',
      data: profile.toJson(),
    );
    return WorkProfileModel.fromJson(data as Map<String, dynamic>);
  }
}
