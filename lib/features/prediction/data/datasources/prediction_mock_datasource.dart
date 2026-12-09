import '../../../../core/config/app_config.dart';
import '../../../../core/error/failures.dart';
import '../../../check_in/data/mock/check_in_mock_data.dart';
import '../../../check_in/data/models/check_in_model.dart';
import '../../../profile/domain/entities/work_profile_entity.dart';
import '../../domain/constants/prediction_copy.dart';
import '../../domain/entities/prediction_entity.dart';
import '../mock/prediction_mock_data.dart';
import '../models/prediction_model.dart';
import 'prediction_remote_datasource.dart';

class PredictionMockDataSource implements PredictionRemoteDataSource {
  @override
  Future<PredictionModel?> getLatestPrediction() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return PredictionMockData.activeLatest;
  }

  @override
  Future<PredictionModel> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
    WorkProfileEntity? profile,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (AppConfig.debugForcePredictionError) {
      throw const NetworkFailure();
    }

    final workHours = profile?.workHoursPerDay ?? AppConfig.defaultWorkHours;
    final hasWfh = profile?.hasWfhSetup ?? true;
    final isService = profile?.companyType == CompanyType.service;

    final hoursFactor = ((workHours - 6).clamp(0, 10) / 10) * 0.12;
    final wfhAdjustment = hasWfh ? -0.04 : 0.03;

    final rawScore =
        ((mentalFatigue / 10) * 0.52 +
                (resourceAllocation / 10) * 0.30 +
                hoursFactor +
                wfhAdjustment)
            .clamp(0.05, 0.95);
    final roundedScore = _round2(rawScore);

    final currentLatest = PredictionMockData.activeLatest;
    final delta = currentLatest != null
        ? _round2(roundedScore - currentLatest.burnRate)
        : null;

    final fatigueContrib = _round2(((mentalFatigue - 4) / 6) * 0.14);
    final allocationContrib = _round2(((resourceAllocation - 4) / 6) * 0.09);
    final hoursContrib = _round2(((workHours - 7) / 9) * 0.06);
    final wfhContrib = hasWfh ? -0.03 : 0.03;
    final companyContrib = isService ? 0.02 : -0.02;

    final shapFactors = [
      ShapFactorModel(
        featureName: PredictionCopy.mentalFatigueLabel,
        contribution: fatigueContrib,
        explanation: PredictionCopy.mentalFatigueExplanation(fatigueContrib),
      ),
      ShapFactorModel(
        featureName: PredictionCopy.resourceAllocationLabel,
        contribution: allocationContrib,
        explanation: PredictionCopy.resourceAllocationExplanation(
          allocationContrib,
        ),
      ),
      ShapFactorModel(
        featureName: 'Work hours',
        contribution: hoursContrib,
        explanation: PredictionCopy.workHoursExplanation(hoursContrib),
      ),
      ShapFactorModel(
        featureName: 'Work-from-home setup',
        contribution: wfhContrib,
        explanation: PredictionCopy.wfhExplanation(wfhContrib),
      ),
      ShapFactorModel(
        featureName: 'Company type',
        contribution: companyContrib,
        explanation: PredictionCopy.companyTypeExplanation(companyContrib),
      ),
    ];

    final created = PredictionModel(
      id: 'pred_${DateTime.now().millisecondsSinceEpoch}',
      burnRate: roundedScore,
      level: BurnRateLevel.fromScore(roundedScore),
      deltaFromLastWeek: delta,
      mentalFatigue: mentalFatigue,
      resourceAllocation: resourceAllocation,
      createdAt: DateTime.now(),
      shapFactors: shapFactors,
    );

    PredictionMockData.recordPrediction(created);
    CheckInMockData.recordSubmission(
      CheckInModel(
        id: 'chk_${created.createdAt.millisecondsSinceEpoch}',
        mentalFatigue: mentalFatigue,
        resourceAllocation: resourceAllocation,
        submittedAt: created.createdAt,
      ),
    );

    return created;
  }

  double _round2(double value) => double.parse(value.toStringAsFixed(2));
}
