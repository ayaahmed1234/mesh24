import 'package:equatable/equatable.dart';

import '../../domain/entities/user_entity.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

final class AuthLoading extends AuthState {
  const AuthLoading();
}

final class AuthSuccess extends AuthState {
  const AuthSuccess({this.user, this.message});

  final UserEntity? user;
  final String? message;

  @override
  List<Object?> get props => [user, message];
}

final class AuthEmpty extends AuthState {
  const AuthEmpty({this.shouldShowOnboarding = false});

  final bool shouldShowOnboarding;

  @override
  List<Object?> get props => [shouldShowOnboarding];
}

final class AuthError extends AuthState {
  const AuthError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
