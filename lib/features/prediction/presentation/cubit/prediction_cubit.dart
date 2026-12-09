import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/error_copy.dart';
import '../../../profile/domain/entities/work_profile_entity.dart';
import '../../domain/usecases/prediction_usecases.dart';
import 'prediction_state.dart';

class PredictionCubit extends Cubit<PredictionState> {
  PredictionCubit({
    required this._getLatestPredictionUseCase,
    required this._calculatePredictionUseCase,
  }) : super(const PredictionInitial());

  final GetLatestPredictionUseCase _getLatestPredictionUseCase;
  final CalculatePredictionUseCase _calculatePredictionUseCase;

  Future<void> loadLatestPrediction() async {
    emit(const PredictionLoading());
    final result = await _getLatestPredictionUseCase();
    result.fold(
      onSuccess: (prediction) {
        if (prediction == null) {
          emit(const PredictionEmpty());
        } else {
          emit(PredictionSuccess(prediction));
        }
      },
      onFailure: (failure) => emit(
        PredictionError(
          failure.message,
          errorType: AppErrorType.fromFailure(failure),
        ),
      ),
    );
  }

  Future<void> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
    WorkProfileEntity? profile,
  }) async {
    emit(const PredictionLoading());
    final result = await _calculatePredictionUseCase(
      mentalFatigue: mentalFatigue,
      resourceAllocation: resourceAllocation,
      profile: profile,
    );
    result.fold(
      onSuccess: (prediction) => emit(PredictionSuccess(prediction)),
      onFailure: (failure) => emit(
        PredictionError(
          failure.message,
          errorType: AppErrorType.fromFailure(failure),
        ),
      ),
    );
  }
}
