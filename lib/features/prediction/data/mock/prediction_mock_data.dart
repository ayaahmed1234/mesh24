import '../../domain/entities/prediction_entity.dart';
import '../models/prediction_model.dart';

class PredictionMockData {
  PredictionMockData._();

  static final PredictionModel latestPrediction = PredictionModel(
    id: 'pred_003',
    burnRate: 0.68,
    level: BurnRateLevel.high,
    deltaFromLastWeek: 0.13,
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
    shapFactors: const [
      ShapFactorModel(
        featureName: 'Mental fatigue',
        contribution: 0.12,
        explanation:
            'Your fatigue score had the largest upward contribution to the prediction.',
      ),
      ShapFactorModel(
        featureName: 'Work hours',
        contribution: 0.06,
        explanation:
            'Longer assigned hours had a small upward contribution to the prediction.',
      ),
      ShapFactorModel(
        featureName: 'Resource allocation',
        contribution: 0.04,
        explanation:
            'A fuller project load had a modest upward contribution to the prediction.',
      ),
      ShapFactorModel(
        featureName: 'Work-from-home setup',
        contribution: -0.03,
        explanation:
            'Having a home setup had a slight downward contribution to the prediction.',
      ),
      ShapFactorModel(
        featureName: 'Company type',
        contribution: -0.02,
        explanation:
            'Your profile baseline had a slight downward contribution to the prediction.',
      ),
    ],
  );
}
