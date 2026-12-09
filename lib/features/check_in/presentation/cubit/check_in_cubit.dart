import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_check_in_availability_usecase.dart';
import '../../domain/usecases/submit_check_in_usecase.dart';
import 'check_in_state.dart';

class CheckInCubit extends Cubit<CheckInState> {
  CheckInCubit({
    required this._getCheckInAvailabilityUseCase,
    required this._submitCheckInUseCase,
  }) : super(const CheckInInitial());

  final GetCheckInAvailabilityUseCase _getCheckInAvailabilityUseCase;
  final SubmitCheckInUseCase _submitCheckInUseCase;

  Future<void> loadAvailability() async {
    emit(const CheckInLoading());
    final result = await _getCheckInAvailabilityUseCase();
    result.fold(
      onSuccess: (availability) =>
          emit(CheckInSuccess(availability: availability)),
      onFailure: (failure) => emit(CheckInError(failure.message)),
    );
  }

  Future<void> submitCheckIn({
    required int mentalFatigue,
    required int resourceAllocation,
  }) async {
    emit(const CheckInLoading());
    final submitResult = await _submitCheckInUseCase(
      mentalFatigue: mentalFatigue,
      resourceAllocation: resourceAllocation,
    );

    await submitResult.fold(
      onSuccess: (checkIn) async {
        final availabilityResult = await _getCheckInAvailabilityUseCase();
        availabilityResult.fold(
          onSuccess: (availability) => emit(
            CheckInSuccess(
              availability: availability,
              submittedCheckIn: checkIn,
            ),
          ),
          onFailure: (failure) => emit(CheckInError(failure.message)),
        );
      },
      onFailure: (failure) async => emit(CheckInError(failure.message)),
    );
  }
}
