import '../../../../core/api/api_consumer.dart';
import '../models/check_in_model.dart';
import 'check_in_remote_datasource.dart';

/// Stub for real backend check-in endpoints.
class CheckInRealDataSource implements CheckInRemoteDataSource {
  const CheckInRealDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  @override
  Future<CheckInModel?> getLatestCheckIn() async {
    final data = await _apiConsumer.get('/check-ins/latest');
    if (data == null) return null;
    return CheckInModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<bool> hasSubmittedThisWeek() async {
    final data = await _apiConsumer.get('/check-ins/status');
    if (data is Map<String, dynamic>) {
      return data['submitted_this_week'] as bool? ?? false;
    }
    return false;
  }

  @override
  Future<CheckInModel> submitCheckIn({
    required int mentalFatigue,
    required int resourceAllocation,
  }) async {
    final data = await _apiConsumer.post(
      '/check-ins',
      data: {
        'mental_fatigue': mentalFatigue,
        'resource_allocation': resourceAllocation,
      },
    );
    return CheckInModel.fromJson(data as Map<String, dynamic>);
  }
}
