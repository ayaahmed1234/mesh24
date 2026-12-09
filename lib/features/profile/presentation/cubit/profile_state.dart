import 'package:equatable/equatable.dart';

import '../../domain/entities/work_profile_entity.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

final class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

final class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

final class ProfileSuccess extends ProfileState {
  const ProfileSuccess(this.profile);

  final WorkProfileEntity profile;

  @override
  List<Object?> get props => [profile];
}

final class ProfileEmpty extends ProfileState {
  const ProfileEmpty();
}

final class ProfileError extends ProfileState {
  const ProfileError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
