import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/auth_usecases.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required this._signInUseCase,
    required this._createAccountUseCase,
    required this._forgotPasswordUseCase,
    required this._signOutUseCase,
    required this._getCurrentUserUseCase,
  }) : super(const AuthInitial());

  final SignInUseCase _signInUseCase;
  final CreateAccountUseCase _createAccountUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;
  final SignOutUseCase _signOutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  bool _hasSeenOnboarding = false;

  bool get hasSeenOnboarding => _hasSeenOnboarding;

  void markOnboardingSeen() {
    _hasSeenOnboarding = true;
  }

  Future<void> resolveSplash() async {
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (isClosed) return;

    if (!_hasSeenOnboarding) {
      emit(const AuthEmpty(shouldShowOnboarding: true));
      return;
    }

    await checkSession();
  }

  Future<void> checkSession() async {
    emit(const AuthLoading());
    final result = await _getCurrentUserUseCase();
    result.fold(
      onSuccess: (user) {
        if (user == null) {
          emit(const AuthEmpty());
        } else {
          emit(AuthSuccess(user: user));
        }
      },
      onFailure: (failure) => emit(AuthError(failure.message)),
    );
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(const AuthLoading());
    final result = await _signInUseCase(email: email, password: password);
    result.fold(
      onSuccess: (user) => emit(AuthSuccess(user: user)),
      onFailure: (failure) => emit(AuthError(failure.message)),
    );
  }

  Future<void> createAccount({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    final result = await _createAccountUseCase(
      fullName: fullName,
      email: email,
      password: password,
    );
    result.fold(
      onSuccess: (user) => emit(AuthSuccess(user: user)),
      onFailure: (failure) => emit(AuthError(failure.message)),
    );
  }

  Future<void> forgotPassword({required String email}) async {
    emit(const AuthLoading());
    final result = await _forgotPasswordUseCase(email: email);
    result.fold(
      onSuccess: (_) => emit(
        const AuthSuccess(
          message: 'Password reset link sent. Please check your inbox.',
        ),
      ),
      onFailure: (failure) => emit(AuthError(failure.message)),
    );
  }

  Future<void> signOut() async {
    emit(const AuthLoading());
    final result = await _signOutUseCase();
    result.fold(
      onSuccess: (_) => emit(const AuthEmpty()),
      onFailure: (failure) => emit(AuthError(failure.message)),
    );
  }
}
