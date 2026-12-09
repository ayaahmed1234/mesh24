import '../../../../core/api/api_result.dart';
import '../entities/work_profile_entity.dart';

abstract class ProfileRepository {
  Future<ApiResult<WorkProfileEntity?>> getWorkProfile();

  Future<ApiResult<WorkProfileEntity>> saveWorkProfile(
    WorkProfileEntity profile,
  );
}
