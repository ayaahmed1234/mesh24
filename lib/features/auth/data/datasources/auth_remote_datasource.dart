import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});

  Future<UserModel> createAccount({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> forgotPassword({required String email});

  Future<void> signOut();

  Future<UserModel?> getCurrentUser();
}
