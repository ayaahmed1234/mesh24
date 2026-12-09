import '../../../../core/api/api_result.dart';
import '../../../../core/error/error_handler.dart';
import '../../domain/entities/history_item_entity.dart';
import '../../domain/repositories/history_repository.dart';
import '../datasources/history_remote_datasource.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  const HistoryRepositoryImpl(this._remoteDataSource);

  final HistoryRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<List<HistoryItemEntity>>> getHistory({
    bool simulateEmpty = false,
  }) async {
    try {
      final result = await _remoteDataSource.getHistory(
        simulateEmpty: simulateEmpty,
      );
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
