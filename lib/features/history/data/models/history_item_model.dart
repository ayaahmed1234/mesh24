import '../../../prediction/domain/entities/prediction_entity.dart';
import '../../domain/entities/history_item_entity.dart';

class HistoryItemModel extends HistoryItemEntity {
  const HistoryItemModel({
    required super.id,
    required super.burnRate,
    required super.level,
    required super.topFactor,
    required super.recordedAt,
  });

  factory HistoryItemModel.fromJson(Map<String, dynamic> json) {
    final burnRate = (json['burn_rate'] as num?)?.toDouble() ?? 0.0;
    return HistoryItemModel(
      id: json['id'] as String? ?? '',
      burnRate: burnRate,
      level: BurnRateLevel.fromScore(burnRate),
      topFactor: json['top_factor'] as String? ?? '',
      recordedAt:
          DateTime.tryParse(json['recorded_at'] as String? ?? '') ??
          DateTime.now(),
    );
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
