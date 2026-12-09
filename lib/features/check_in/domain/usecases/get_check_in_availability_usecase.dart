import '../../../../core/api/api_result.dart';
import '../../../../core/config/app_config.dart';
import '../entities/check_in_entity.dart';
import '../repositories/check_in_repository.dart';

/// Determines whether the weekly check-in window is currently open or locked.
///
/// Uses [AppConfig.checkInOpenWeekdays] as the single source of truth for
/// allowed weekdays (currently Thursday to Saturday).
class GetCheckInAvailabilityUseCase {
  const GetCheckInAvailabilityUseCase(this._repository);

  final CheckInRepository _repository;

  Future<ApiResult<CheckInAvailabilityEntity>> call({DateTime? now}) async {
    final current = now ?? DateTime.now();
    final isWindowOpen = AppConfig.checkInOpenWeekdays.contains(current.weekday);
    final nextOpenDate = _calculateNextOpenDate(current, isWindowOpen);

    final submittedResult = await _repository.hasSubmittedThisWeek();
    final latestResult = await _repository.getLatestCheckIn();

    return submittedResult.fold(
      onSuccess: (hasSubmitted) {
        final lastSubmittedAt = latestResult.dataOrNull?.submittedAt;
        return ApiResult.success(
          CheckInAvailabilityEntity(
            isWindowOpen: isWindowOpen,
            hasSubmittedThisWeek: hasSubmitted,
            nextOpenDate: nextOpenDate,
            lastSubmittedAt: lastSubmittedAt,
          ),
        );
      },
      onFailure: ApiResult.failure,
    );
  }

  DateTime _calculateNextOpenDate(DateTime current, bool isWindowOpen) {
    final openDays = AppConfig.checkInOpenWeekdays;
    if (openDays.isEmpty) return current;

    final startOfToday = DateTime(current.year, current.month, current.day);
    // Search forward up to 7 days for the next opening day.
    final startOffset = isWindowOpen ? 1 : 0;
    for (int offset = startOffset; offset <= 7; offset++) {
      final candidate = startOfToday.add(Duration(days: offset));
      if (openDays.contains(candidate.weekday)) {
        return candidate;
      }
    }
    return startOfToday;
  }
}
