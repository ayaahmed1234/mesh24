import '../../../profile/domain/entities/work_profile_entity.dart';
import '../models/prediction_model.dart';

abstract class PredictionRemoteDataSource {
  Future<PredictionModel?> getLatestPrediction();

  Future<PredictionModel> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
    WorkProfileEntity? profile,
  });
}
