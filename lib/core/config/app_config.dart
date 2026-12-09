/// Debug override states for weekly check-in availability.
enum DebugCheckInState { open, locked, alreadySubmitted }

/// Central application configuration.
///
/// Holds environment endpoints, mock-vs-real switch, check-in interval days,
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

  /// Rolling interval in days before the next weekly check-in opens.
  static const int checkInIntervalDays = 7;

  /// Temporary debug override for weekly check-in availability state.
  /// REMOVE BEFORE DELIVERY
  static const DebugCheckInState? debugForceCheckInState = null;

  /// Temporary debug flag to force a connection error during prediction.
  /// REMOVE BEFORE DELIVERY
  static const bool debugForcePredictionError = false;

  /// Job level range (unconfirmed, kept here for easy adjustment).
  static const int jobLevelMin = 0;
  static const int jobLevelMax = 5;
  static const int defaultJobLevel = 2;

  /// Daily work hours range (unconfirmed, kept here for easy adjustment).
  static const int workHoursMin = 1;
  static const int workHoursMax = 16;
  static const int defaultWorkHours = 7;

  /// Mental fatigue score range (unconfirmed, kept here for easy adjustment).
  static const int mentalFatigueMin = 0;
  static const int mentalFatigueMax = 10;
  static const int defaultMentalFatigue = 5;

  /// Resource allocation range (unconfirmed, kept here for easy adjustment).
  static const int resourceAllocationMin = 1;
  static const int resourceAllocationMax = 10;
  static const int defaultResourceAllocation = 5;
  static const int resourceAllocationChipsPerRow = 5;

  /// Temporary burn rate risk thresholds.
  static const double burnRateLowThreshold = 0.35;
  static const double burnRateHighThreshold = 0.60;

  /// Duration per step on the calculating screen.
  static const Duration calculatingStepDuration = Duration(milliseconds: 900);
}
