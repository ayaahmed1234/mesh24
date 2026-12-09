import '../../domain/entities/prediction_entity.dart';
import '../mock/prediction_mock_data.dart';
import '../models/prediction_model.dart';
import 'prediction_remote_datasource.dart';

class PredictionMockDataSource implements PredictionRemoteDataSource {
  PredictionModel? _latest = PredictionMockData.latestPrediction;

  @override
  Future<PredictionModel?> getLatestPrediction() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return _latest;
  }

  @override
  Future<PredictionModel> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));

    final rawScore =
        ((mentalFatigue / 10) * 0.6 + (resourceAllocation / 10) * 0.35).clamp(
          0.05,
          0.95,
        );
    final roundedScore = double.parse(rawScore.toStringAsFixed(2));
    final previous = _latest?.burnRate ?? 0.55;

    _latest = PredictionModel(
      id: 'pred_${DateTime.now().millisecondsSinceEpoch}',
      burnRate: roundedScore,
      level: BurnRateLevel.fromScore(roundedScore),
      deltaFromLastWeek: double.parse(
        (roundedScore - previous).toStringAsFixed(2),
      ),
      createdAt: DateTime.now(),
      shapFactors: PredictionMockData.latestPrediction.shapFactors,
    );

    return _latest!;
  }
}
