import '../../../../core/api/api_result.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignInUseCase {
  const SignInUseCase(this._repository);

  final AuthRepository _repository;

  Future<ApiResult<UserEntity>> call({
    required String email,
    required String password,
  }) {
    return _repository.signIn(email: email, password: password);
  }
}

class CreateAccountUseCase {
  const CreateAccountUseCase(this._repository);

  final AuthRepository _repository;

  Future<ApiResult<UserEntity>> call({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _repository.createAccount(
      fullName: fullName,
      email: email,
      password: password,
    );
  }
}

class ForgotPasswordUseCase {
  const ForgotPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<ApiResult<void>> call({required String email}) {
    return _repository.forgotPassword(email: email);
  }
}

class SignOutUseCase {
  const SignOutUseCase(this._repository);

  final AuthRepository _repository;

  Future<ApiResult<void>> call() {
    return _repository.signOut();
  }
}

class GetCurrentUserUseCase {
  const GetCurrentUserUseCase(this._repository);

  final AuthRepository _repository;

  Future<ApiResult<UserEntity?>> call() {
    return _repository.getCurrentUser();
  }
}
