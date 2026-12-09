import '../../../../core/api/api_result.dart';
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
  }) {
    return _repository.calculatePrediction(
      mentalFatigue: mentalFatigue,
      resourceAllocation: resourceAllocation,
    );
  }
}
