import '../../../prediction/domain/entities/prediction_entity.dart';
import '../models/history_item_model.dart';

class HistoryMockData {
  HistoryMockData._();

  static final List<HistoryItemModel> items = [
    HistoryItemModel(
      id: 'hist_004',
      burnRate: 0.68,
      level: BurnRateLevel.high,
      topFactor: 'Mental fatigue',
      recordedAt: DateTime.now(),
    ),
    HistoryItemModel(
      id: 'hist_003',
      burnRate: 0.55,
      level: BurnRateLevel.moderate,
      topFactor: 'Mental fatigue',
      recordedAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    HistoryItemModel(
      id: 'hist_002',
      burnRate: 0.47,
      level: BurnRateLevel.moderate,
      topFactor: 'Work hours',
      recordedAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
    HistoryItemModel(
      id: 'hist_001',
      burnRate: 0.31,
      level: BurnRateLevel.low,
      topFactor: 'Resource allocation',
      recordedAt: DateTime.now().subtract(const Duration(days: 21)),
    ),
  ];

  static const List<HistoryItemModel> emptyItems = [];
}
