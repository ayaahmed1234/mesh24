import '../mock/check_in_mock_data.dart';
import '../models/check_in_model.dart';
import 'check_in_remote_datasource.dart';

class CheckInMockDataSource implements CheckInRemoteDataSource {
  final List<CheckInModel> _items = List<CheckInModel>.from(
    CheckInMockData.submissions,
  );
  bool _submittedThisWeek = false;

  @override
  Future<CheckInModel?> getLatestCheckIn() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (_items.isEmpty) return null;
    return _items.first;
  }

  @override
  Future<bool> hasSubmittedThisWeek() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _submittedThisWeek;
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
    _items.insert(0, created);
    _submittedThisWeek = true;
    return created;
  }
}
