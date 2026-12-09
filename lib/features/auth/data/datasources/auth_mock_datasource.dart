import '../../../../core/error/failures.dart';
import '../mock/auth_mock_data.dart';
import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

class AuthMockDataSource implements AuthRemoteDataSource {
  final Map<String, ({UserModel user, String password})> _accounts = {
    AuthMockData.demoEmail: (
      user: AuthMockData.defaultUser,
      password: AuthMockData.demoPassword,
    ),
  };

  UserModel? _currentUser;

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final normalizedEmail = email.trim().toLowerCase();
    final record = _accounts[normalizedEmail];

    if (record == null || record.password != password) {
      throw const UnauthorizedFailure(message: 'Invalid email or password.');
    }

    _currentUser = record.user;
    AuthMockData.isDemoUserSession =
        record.user.id == AuthMockData.defaultUser.id;
    return _currentUser!;
  }

  @override
  Future<UserModel> createAccount({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final normalizedEmail = email.trim().toLowerCase();

    if (_accounts.containsKey(normalizedEmail)) {
      throw const ValidationFailure(
        message: 'An account with this email already exists.',
      );
    }

    final user = UserModel(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName.trim(),
      email: normalizedEmail,
      hasCompletedWorkProfile: false,
    );
    _accounts[normalizedEmail] = (user: user, password: password);
    _currentUser = user;
    AuthMockData.isDemoUserSession = false;
    return user;
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }

  @override
  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
    AuthMockData.isDemoUserSession = false;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _currentUser;
  }
}
