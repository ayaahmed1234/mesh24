import '../../../../core/api/api_result.dart';
import '../../../../core/config/app_config.dart';
import '../../../prediction/domain/repositories/prediction_repository.dart';
import '../entities/check_in_entity.dart';
import '../repositories/check_in_repository.dart';

/// Determines whether the weekly check-in is open or waiting based on a rolling
/// [AppConfig.checkInIntervalDays]-day interval from the last submission.
class GetCheckInAvailabilityUseCase {
  const GetCheckInAvailabilityUseCase(
    this._repository,
    this._predictionRepository,
  );

  final CheckInRepository _repository;
  final PredictionRepository _predictionRepository;

  Future<ApiResult<CheckInAvailabilityEntity>> call({DateTime? now}) async {
    final current = now ?? DateTime.now();

    final latestPredictionResult = await _predictionRepository
        .getLatestPrediction();
    final hasNoSavedPrediction = latestPredictionResult.fold(
      onSuccess: (prediction) => prediction == null,
      onFailure: (_) => false,
    );
    if (hasNoSavedPrediction) {
      return const ApiResult.success(
        CheckInAvailabilityEntity(
          isOpen: true,
          nextOpenDate: null,
          hasSubmittedRecently: false,
        ),
      );
    }

    final latestResult = await _repository.getLatestCheckIn();

    return latestResult.fold(
      onSuccess: (latestCheckIn) {
        final lastSubmittedAt = latestCheckIn?.submittedAt;
        if (lastSubmittedAt == null) {
          return const ApiResult.success(
            CheckInAvailabilityEntity(
              isOpen: true,
              nextOpenDate: null,
              hasSubmittedRecently: false,
            ),
          );
        }

        final nextOpenDate = lastSubmittedAt.add(
          const Duration(days: AppConfig.checkInIntervalDays),
        );
        final isOpen = !current.isBefore(nextOpenDate);

        return ApiResult.success(
          CheckInAvailabilityEntity(
            isOpen: isOpen,
            nextOpenDate: nextOpenDate,
            hasSubmittedRecently: !isOpen,
            lastSubmittedAt: lastSubmittedAt,
          ),
        );
      },
      onFailure: ApiResult.failure,
    );
  }
}
