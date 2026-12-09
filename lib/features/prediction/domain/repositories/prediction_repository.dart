import '../../../../core/api/api_result.dart';
import '../entities/prediction_entity.dart';

abstract class PredictionRepository {
  Future<ApiResult<PredictionEntity?>> getLatestPrediction();

  Future<ApiResult<PredictionEntity>> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
  });
}
