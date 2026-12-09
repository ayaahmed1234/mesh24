import '../../../../core/api/api_result.dart';
import '../../../../core/error/error_handler.dart';
import '../../domain/entities/prediction_entity.dart';
import '../../domain/repositories/prediction_repository.dart';
import '../datasources/prediction_remote_datasource.dart';

class PredictionRepositoryImpl implements PredictionRepository {
  const PredictionRepositoryImpl(this._remoteDataSource);

  final PredictionRemoteDataSource _remoteDataSource;

  @override
  Future<ApiResult<PredictionEntity?>> getLatestPrediction() async {
    try {
      final result = await _remoteDataSource.getLatestPrediction();
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  @override
  Future<ApiResult<PredictionEntity>> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
  }) async {
    try {
      final result = await _remoteDataSource.calculatePrediction(
        mentalFatigue: mentalFatigue,
        resourceAllocation: resourceAllocation,
      );
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
