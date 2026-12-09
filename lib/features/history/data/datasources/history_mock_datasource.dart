import '../mock/history_mock_data.dart';
import '../models/history_item_model.dart';
import 'history_remote_datasource.dart';

class HistoryMockDataSource implements HistoryRemoteDataSource {
  @override
  Future<List<HistoryItemModel>> getHistory({
    bool simulateEmpty = false,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (simulateEmpty) {
      return HistoryMockData.emptyItems;
    }
    return HistoryMockData.items;
  }
}
