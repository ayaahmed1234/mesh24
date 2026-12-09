import '../../../../core/api/api_consumer.dart';
import '../models/prediction_model.dart';
import 'prediction_remote_datasource.dart';

/// Stub for real backend prediction endpoints.
class PredictionRealDataSource implements PredictionRemoteDataSource {
  const PredictionRealDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  @override
  Future<PredictionModel?> getLatestPrediction() async {
    final data = await _apiConsumer.get('/predictions/latest');
    if (data == null) return null;
    return PredictionModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<PredictionModel> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
  }) async {
    final data = await _apiConsumer.post(
      '/predictions/calculate',
      data: {
        'mental_fatigue': mentalFatigue,
        'resource_allocation': resourceAllocation,
      },
    );
    return PredictionModel.fromJson(data as Map<String, dynamic>);
  }
}
