import '../../../auth/data/mock/auth_mock_data.dart';
import '../mock/check_in_mock_data.dart';
import '../models/check_in_model.dart';
import 'check_in_remote_datasource.dart';

class CheckInMockDataSource implements CheckInRemoteDataSource {
  final List<CheckInModel> _demoItems = List<CheckInModel>.from(
    CheckInMockData.submissions,
  );
  final List<CheckInModel> _customItems = [];

  @override
  Future<CheckInModel?> getLatestCheckIn() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final items = AuthMockData.isDemoUserSession ? _demoItems : _customItems;
    if (items.isEmpty) return null;
    return items.first;
  }

  @override
  Future<CheckInModel> submitCheckIn({
    required int mentalFatigue,
    required int resourceAllocation,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final created = CheckInModel(
      id: 'chk_${DateTime.now().millisecondsSinceEpoch}',
      mentalFatigue: mentalFatigue,
      resourceAllocation: resourceAllocation,
      submittedAt: DateTime.now(),
    );
    final items = AuthMockData.isDemoUserSession ? _demoItems : _customItems;
    items.insert(0, created);
    return created;
  }
}
