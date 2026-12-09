/// Central application configuration.
///
/// Holds environment endpoints, mock-vs-real switch, check-in window days,
/// and unconfirmed input/prediction constants in one place.
class AppConfig {
  AppConfig._();

  /// Official application display name.
  static const String appName = 'mesh 24/7';

  /// Base URL for backend API requests (never hardcode in datasources).
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.steady.app/v1',
  );

  /// Single switch in DI to toggle between mock and real remote datasources.
  static const bool useMockData = true;

  /// Network timeouts.
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  /// Weekly check-in open weekdays (temporary assumption: Thursday to Saturday).
  /// Uses [DateTime.weekday] values (Monday = 1 .. Sunday = 7).
  static const List<int> checkInOpenWeekdays = [
    DateTime.thursday,
    DateTime.friday,
    DateTime.saturday,
  ];

  /// Job level range (unconfirmed, kept here for easy adjustment).
  static const int jobLevelMin = 0;
  static const int jobLevelMax = 5;

  /// Mental fatigue score range (unconfirmed, kept here for easy adjustment).
  static const int mentalFatigueMin = 0;
  static const int mentalFatigueMax = 10;

  /// Resource allocation range.
  static const int resourceAllocationMin = 1;
  static const int resourceAllocationMax = 10;

  /// Temporary burn rate risk thresholds.
  static const double burnRateLowThreshold = 0.35;
  static const double burnRateHighThreshold = 0.60;
}
