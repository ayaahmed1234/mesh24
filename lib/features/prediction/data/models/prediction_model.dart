import '../../domain/entities/prediction_entity.dart';

class ShapFactorModel extends ShapFactorEntity {
  const ShapFactorModel({
    required super.featureName,
    required super.contribution,
    required super.explanation,
  });

  factory ShapFactorModel.fromJson(Map<String, dynamic> json) {
    return ShapFactorModel(
      featureName: json['feature_name'] as String? ?? '',
      contribution: (json['contribution'] as num?)?.toDouble() ?? 0.0,
      explanation: json['explanation'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'feature_name': featureName,
      'contribution': contribution,
      'explanation': explanation,
    };
  }
}

class PredictionModel extends PredictionEntity {
  const PredictionModel({
    required super.id,
    required super.burnRate,
    required super.level,
    required super.createdAt,
    required super.shapFactors,
    super.deltaFromLastWeek,
    super.mentalFatigue,
    super.resourceAllocation,
  });

  factory PredictionModel.fromJson(Map<String, dynamic> json) {
    final burnRate = (json['burn_rate'] as num?)?.toDouble() ?? 0.0;
    final factorsJson = json['shap_factors'] as List<dynamic>? ?? const [];

    return PredictionModel(
      id: json['id'] as String? ?? '',
      burnRate: burnRate,
      level: BurnRateLevel.fromScore(burnRate),
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.now(),
      deltaFromLastWeek: (json['delta_from_last_week'] as num?)?.toDouble(),
      mentalFatigue: (json['mental_fatigue'] as num?)?.toInt(),
      resourceAllocation: (json['resource_allocation'] as num?)?.toInt(),
      shapFactors: factorsJson
          .map((e) => ShapFactorModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'burn_rate': burnRate,
      'level': level.name,
      'created_at': createdAt.toIso8601String(),
      'delta_from_last_week': deltaFromLastWeek,
      'mental_fatigue': mentalFatigue,
      'resource_allocation': resourceAllocation,
      'shap_factors': shapFactors
          .map(
            (e) => ShapFactorModel(
              featureName: e.featureName,
              contribution: e.contribution,
              explanation: e.explanation,
            ).toJson(),
          )
          .toList(),
    };
  }
}
