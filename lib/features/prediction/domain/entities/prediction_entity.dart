import 'package:equatable/equatable.dart';

import '../../../../core/config/app_config.dart';

enum BurnRateLevel {
  low('Low'),
  moderate('Moderate'),
  high('High');

  const BurnRateLevel(this.label);
  final String label;

  static BurnRateLevel fromScore(double score) {
    if (score < AppConfig.burnRateLowThreshold) return BurnRateLevel.low;
    if (score < AppConfig.burnRateHighThreshold) return BurnRateLevel.moderate;
    return BurnRateLevel.high;
  }
}

class ShapFactorEntity extends Equatable {
  const ShapFactorEntity({
    required this.featureName,
    required this.contribution,
    required this.explanation,
  });

  final String featureName;
  final double contribution;
  final String explanation;

  bool get isIncrease => contribution >= 0;

  @override
  List<Object?> get props => [featureName, contribution, explanation];
}

class PredictionEntity extends Equatable {
  const PredictionEntity({
    required this.id,
    required this.burnRate,
    required this.level,
    required this.createdAt,
    required this.shapFactors,
    this.deltaFromLastWeek,
    this.mentalFatigue,
    this.resourceAllocation,
  });

  final String id;
  final double burnRate;
  final BurnRateLevel level;
  final DateTime createdAt;
  final List<ShapFactorEntity> shapFactors;
  final double? deltaFromLastWeek;
  final int? mentalFatigue;
  final int? resourceAllocation;

  @override
  List<Object?> get props => [
    id,
    burnRate,
    level,
    createdAt,
    shapFactors,
    deltaFromLastWeek,
    mentalFatigue,
    resourceAllocation,
  ];
}
