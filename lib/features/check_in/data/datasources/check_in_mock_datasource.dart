import '../mock/check_in_mock_data.dart';
import '../models/check_in_model.dart';
import 'check_in_remote_datasource.dart';

class CheckInMockDataSource implements CheckInRemoteDataSource {
  @override
  Future<CheckInModel?> getLatestCheckIn() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return CheckInMockData.activeLatest;
  }

  /// Validates and packages the check-in payload without persisting
  /// `lastSubmittedAt`. Submission is recorded only when prediction succeeds.
  @override
  Future<CheckInModel> submitCheckIn({
    required int mentalFatigue,
    required int resourceAllocation,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return CheckInModel(
      id: 'chk_${DateTime.now().millisecondsSinceEpoch}',
      mentalFatigue: mentalFatigue,
      resourceAllocation: resourceAllocation,
      submittedAt: DateTime.now(),
    );
  }
}
