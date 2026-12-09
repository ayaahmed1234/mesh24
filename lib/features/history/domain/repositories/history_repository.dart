import '../../../../core/api/api_result.dart';
import '../entities/history_item_entity.dart';

abstract class HistoryRepository {
  Future<ApiResult<List<HistoryItemEntity>>> getHistory({
    bool simulateEmpty = false,
  });
}
