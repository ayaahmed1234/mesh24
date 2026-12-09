import '../../../../core/api/api_consumer.dart';
import '../models/history_item_model.dart';
import 'history_remote_datasource.dart';

/// Stub for real backend history endpoints.
class HistoryRealDataSource implements HistoryRemoteDataSource {
  const HistoryRealDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  @override
  Future<List<HistoryItemModel>> getHistory({
    bool simulateEmpty = false,
  }) async {
    final data = await _apiConsumer.get('/history');
    if (data is! List<dynamic>) return const [];
    return data
        .map((e) => HistoryItemModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
