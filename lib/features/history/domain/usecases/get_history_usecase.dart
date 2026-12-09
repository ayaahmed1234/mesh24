import '../../../../core/api/api_result.dart';
import '../entities/history_item_entity.dart';
import '../repositories/history_repository.dart';

class GetHistoryUseCase {
  const GetHistoryUseCase(this._repository);

  final HistoryRepository _repository;

  Future<ApiResult<List<HistoryItemEntity>>> call({
    bool simulateEmpty = false,
  }) {
    return _repository.getHistory(simulateEmpty: simulateEmpty);
  }
}
