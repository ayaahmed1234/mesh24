import '../../../../core/api/api_result.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<ApiResult<UserEntity>> signIn({
    required String email,
    required String password,
  });

  Future<ApiResult<UserEntity>> createAccount({
    required String fullName,
    required String email,
    required String password,
  });

  Future<ApiResult<void>> forgotPassword({required String email});

  Future<ApiResult<void>> signOut();

  Future<ApiResult<UserEntity?>> getCurrentUser();
}
