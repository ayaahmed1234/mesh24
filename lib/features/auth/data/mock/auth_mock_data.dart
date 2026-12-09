import '../models/user_model.dart';

class AuthMockData {
  AuthMockData._();

  static const String demoEmail = 'sara@company.com';
  static const String demoPassword = 'Password123';

  static const UserModel defaultUser = UserModel(
    id: 'usr_001',
    fullName: 'Sara Ahmed',
    email: demoEmail,
    hasCompletedWorkProfile: true,
  );

  /// Tracks in-memory whether the active session belongs to the seeded demo user.
  static bool isDemoUserSession = false;
}
