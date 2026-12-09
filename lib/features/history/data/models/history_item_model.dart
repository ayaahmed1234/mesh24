import '../../../prediction/data/models/prediction_model.dart';
import '../../../prediction/domain/entities/prediction_entity.dart';
import '../../domain/entities/history_item_entity.dart';

class HistoryItemModel extends HistoryItemEntity {
  const HistoryItemModel({
    required super.id,
    required super.burnRate,
    required super.level,
    required super.topFactor,
    required super.recordedAt,
    super.prediction,
  });

  factory HistoryItemModel.fromPrediction(PredictionModel prediction) {
    final topFactor = _resolveTopFactor(prediction.shapFactors);
    return HistoryItemModel(
      id: prediction.id,
      burnRate: prediction.burnRate,
      level: BurnRateLevel.fromScore(prediction.burnRate),
      topFactor: topFactor,
      recordedAt: prediction.createdAt,
      prediction: prediction,
    );
  }

  factory HistoryItemModel.fromJson(Map<String, dynamic> json) {
    final burnRate = (json['burn_rate'] as num?)?.toDouble() ?? 0.0;
    final recordedAt =
        DateTime.tryParse(json['recorded_at'] as String? ?? '') ??
        DateTime.now();
    final id = json['id'] as String? ?? '';
    final predictionJson = json['prediction'];
    final prediction = predictionJson is Map<String, dynamic>
        ? PredictionModel.fromJson(predictionJson)
        : null;

    return HistoryItemModel(
      id: id,
      burnRate: burnRate,
      level: BurnRateLevel.fromScore(burnRate),
      topFactor: json['top_factor'] as String? ?? '',
      recordedAt: recordedAt,
      prediction: prediction,
    );
  }

  static String _resolveTopFactor(List<ShapFactorEntity> factors) {
    if (factors.isEmpty) return '';
    var top = factors.first;
    for (final factor in factors.skip(1)) {
      if (factor.contribution.abs() > top.contribution.abs()) {
        top = factor;
      }
    }
    return top.featureName;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'burn_rate': burnRate,
      'level': level.name,
      'top_factor': topFactor,
      'recorded_at': recordedAt.toIso8601String(),
    };
  }
}
