import '../../../../core/api/api_consumer.dart';
import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

/// Stub for real backend auth endpoints.
class AuthRealDataSource implements AuthRemoteDataSource {
  const AuthRealDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    final data = await _apiConsumer.post(
      '/auth/sign-in',
      data: {'email': email, 'password': password},
    );
    return UserModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<UserModel> createAccount({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final data = await _apiConsumer.post(
      '/auth/register',
      data: {'full_name': fullName, 'email': email, 'password': password},
    );
    return UserModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    await _apiConsumer.post('/auth/forgot-password', data: {'email': email});
  }

  @override
  Future<void> signOut() async {
    await _apiConsumer.post('/auth/sign-out');
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final data = await _apiConsumer.get('/auth/me');
    if (data == null) return null;
    return UserModel.fromJson(data as Map<String, dynamic>);
  }
}
