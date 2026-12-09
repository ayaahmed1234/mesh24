import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_copy.dart';
import '../../domain/entities/work_profile_entity.dart';
import '../../domain/usecases/profile_usecases.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required this._getWorkProfileUseCase,
    required this._saveWorkProfileUseCase,
  }) : super(const ProfileInitial());

  final GetWorkProfileUseCase _getWorkProfileUseCase;
  final SaveWorkProfileUseCase _saveWorkProfileUseCase;

  Future<void> loadProfile() async {
    emit(const ProfileLoading());
    final result = await _getWorkProfileUseCase();
    result.fold(
      onSuccess: (profile) {
        if (profile == null) {
          emit(const ProfileEmpty());
        } else {
          emit(ProfileSuccess(profile));
        }
      },
      onFailure: (failure) => emit(
        ProfileError(
          failure.message,
          errorType: AppErrorType.fromFailure(failure),
        ),
      ),
    );
  }

  Future<void> saveProfile(WorkProfileEntity profile) async {
    emit(const ProfileLoading());
    final result = await _saveWorkProfileUseCase(profile);
    result.fold(
      onSuccess: (saved) => emit(ProfileSuccess(saved)),
      onFailure: (failure) => emit(
        ProfileError(
          failure.message,
          errorType: AppErrorType.fromFailure(failure),
        ),
      ),
    );
  }

  void reset() => emit(const ProfileInitial());
}
