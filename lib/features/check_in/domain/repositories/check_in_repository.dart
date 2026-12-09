import '../../../../core/api/api_result.dart';
import '../entities/check_in_entity.dart';

abstract class CheckInRepository {
  Future<ApiResult<CheckInEntity?>> getLatestCheckIn();

  Future<ApiResult<bool>> hasSubmittedThisWeek();

  Future<ApiResult<CheckInEntity>> submitCheckIn({
    required int mentalFatigue,
    required int resourceAllocation,
  });
}
