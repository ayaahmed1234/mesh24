import '../models/check_in_model.dart';

class CheckInMockData {
  CheckInMockData._();

  static final List<CheckInModel> submissions = [
    CheckInModel(
      id: 'chk_003',
      mentalFatigue: 8,
      resourceAllocation: 6,
      submittedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    CheckInModel(
      id: 'chk_002',
      mentalFatigue: 6,
      resourceAllocation: 5,
      submittedAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
    CheckInModel(
      id: 'chk_001',
      mentalFatigue: 5,
      resourceAllocation: 4,
      submittedAt: DateTime.now().subtract(const Duration(days: 21)),
    ),
  ];
}
