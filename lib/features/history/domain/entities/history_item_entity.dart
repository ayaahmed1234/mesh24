import 'package:equatable/equatable.dart';

import '../../../prediction/domain/entities/prediction_entity.dart';

class HistoryItemEntity extends Equatable {
  const HistoryItemEntity({
    required this.id,
    required this.burnRate,
    required this.level,
    required this.topFactor,
    required this.recordedAt,
  });

  final String id;
  final double burnRate;
  final BurnRateLevel level;
  final String topFactor;
  final DateTime recordedAt;

  @override
  List<Object?> get props => [id, burnRate, level, topFactor, recordedAt];
}
