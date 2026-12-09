import '../../../../core/api/api_result.dart';
import '../../../profile/domain/entities/work_profile_entity.dart';
import '../entities/prediction_entity.dart';
import '../repositories/prediction_repository.dart';

class GetLatestPredictionUseCase {
  const GetLatestPredictionUseCase(this._repository);

  final PredictionRepository _repository;

  Future<ApiResult<PredictionEntity?>> call() {
    return _repository.getLatestPrediction();
  }
}

class CalculatePredictionUseCase {
  const CalculatePredictionUseCase(this._repository);

  final PredictionRepository _repository;

  Future<ApiResult<PredictionEntity>> call({
    required int mentalFatigue,
    required int resourceAllocation,
    WorkProfileEntity? profile,
  }) {
    return _repository.calculatePrediction(
      mentalFatigue: mentalFatigue,
      resourceAllocation: resourceAllocation,
      profile: profile,
    );
  }
}
