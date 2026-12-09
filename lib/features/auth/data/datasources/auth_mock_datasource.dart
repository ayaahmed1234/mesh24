import '../mock/auth_mock_data.dart';
import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

class AuthMockDataSource implements AuthRemoteDataSource {
  UserModel? _currentUser = AuthMockData.defaultUser;

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _currentUser = UserModel(
      id: AuthMockData.defaultUser.id,
      fullName: AuthMockData.defaultUser.fullName,
      email: email,
      hasCompletedWorkProfile: true,
    );
    return _currentUser!;
  }

  @override
  Future<UserModel> createAccount({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _currentUser = UserModel(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      email: email,
      hasCompletedWorkProfile: false,
    );
    return _currentUser!;
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _currentUser;
  }
}
