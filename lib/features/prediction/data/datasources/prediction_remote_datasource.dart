import '../models/prediction_model.dart';

abstract class PredictionRemoteDataSource {
  Future<PredictionModel?> getLatestPrediction();

  Future<PredictionModel> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
  });
}
