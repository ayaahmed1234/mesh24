import '../../../../core/api/api_consumer.dart';
import '../../../profile/domain/entities/work_profile_entity.dart';
import '../models/prediction_model.dart';
import 'prediction_remote_datasource.dart';

/// Stub for real backend prediction endpoints.
class PredictionRealDataSource implements PredictionRemoteDataSource {
  const PredictionRealDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  @override
  Future<PredictionModel?> getLatestPrediction() async {
    final data = await _apiConsumer.get('/predictions/latest');
    if (data == null) return null;
    return PredictionModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<PredictionModel> calculatePrediction({
    required int mentalFatigue,
    required int resourceAllocation,
    WorkProfileEntity? profile,
  }) async {
    final data = await _apiConsumer.post(
      '/predictions/calculate',
      data: {
        'mental_fatigue': mentalFatigue,
        'resource_allocation': resourceAllocation,
        if (profile != null) ...{
          'company_type': profile.companyType.name,
          'job_level': profile.jobLevel,
          'work_hours_per_day': profile.workHoursPerDay,
          'has_wfh_setup': profile.hasWfhSetup,
        },
      },
    );
    return PredictionModel.fromJson(data as Map<String, dynamic>);
  }
}
