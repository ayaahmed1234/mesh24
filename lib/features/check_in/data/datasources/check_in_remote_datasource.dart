import '../models/check_in_model.dart';

abstract class CheckInRemoteDataSource {
  Future<CheckInModel?> getLatestCheckIn();

  Future<bool> hasSubmittedThisWeek();

  Future<CheckInModel> submitCheckIn({
    required int mentalFatigue,
    required int resourceAllocation,
  });
}
