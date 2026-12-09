import '../models/user_model.dart';

class AuthMockData {
  AuthMockData._();

  static const UserModel defaultUser = UserModel(
    id: 'usr_001',
    fullName: 'Sara Ahmed',
    email: 'sara@company.com',
    hasCompletedWorkProfile: true,
  );
}
