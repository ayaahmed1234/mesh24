import '../../../auth/data/mock/auth_mock_data.dart';
import '../models/check_in_model.dart';

class CheckInMockData {
  CheckInMockData._();

  static final List<CheckInModel> submissions = [
    CheckInModel(
      id: 'chk_003',
      mentalFatigue: 8,
      resourceAllocation: 6,
      submittedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    CheckInModel(
      id: 'chk_002',
      mentalFatigue: 6,
      resourceAllocation: 5,
      submittedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    CheckInModel(
      id: 'chk_001',
      mentalFatigue: 5,
      resourceAllocation: 4,
      submittedAt: DateTime.now().subtract(const Duration(days: 17)),
    ),
  ];

  /// In-memory check-in submissions for the seeded demo user.
  static final List<CheckInModel> demoSubmissions = List<CheckInModel>.from(
    submissions,
  );

  /// In-memory check-in submissions for a newly created account (starts empty).
  static final List<CheckInModel> customSubmissions = [];

  static List<CheckInModel> get activeSubmissions =>
      AuthMockData.isDemoUserSession ? demoSubmissions : customSubmissions;

  static CheckInModel? get activeLatest =>
      activeSubmissions.isEmpty ? null : activeSubmissions.first;

  static void recordSubmission(CheckInModel submission) {
    activeSubmissions.insert(0, submission);
  }
}
