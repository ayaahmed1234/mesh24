import '../../domain/constants/prediction_copy.dart';
import '../../domain/entities/prediction_entity.dart';
import '../models/prediction_model.dart';

class PredictionMockData {
  PredictionMockData._();

  static final PredictionModel latestPrediction = PredictionModel(
    id: 'pred_003',
    burnRate: 0.68,
    level: BurnRateLevel.fromScore(0.68),
    deltaFromLastWeek: 0.13,
    mentalFatigue: 8,
    resourceAllocation: 6,
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
    shapFactors: [
      ShapFactorModel(
        featureName: PredictionCopy.mentalFatigueLabel,
        contribution: 0.12,
        explanation: PredictionCopy.mentalFatigueExplanation(0.12),
      ),
      ShapFactorModel(
        featureName: PredictionCopy.resourceAllocationLabel,
        contribution: 0.08,
        explanation: PredictionCopy.resourceAllocationExplanation(0.08),
      ),
      ShapFactorModel(
        featureName: 'Work hours',
        contribution: 0.05,
        explanation: PredictionCopy.workHoursExplanation(0.05),
      ),
      ShapFactorModel(
        featureName: 'Work-from-home setup',
        contribution: -0.03,
        explanation: PredictionCopy.wfhExplanation(-0.03),
      ),
      ShapFactorModel(
        featureName: 'Company type',
        contribution: -0.02,
        explanation: PredictionCopy.companyTypeExplanation(-0.02),
      ),
    ],
  );
}
