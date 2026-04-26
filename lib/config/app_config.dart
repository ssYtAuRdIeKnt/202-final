class AppConfig {
  AppConfig._();

  /// Spring Boot base URL. Your old Render URL is gone — default is local GymCycles.
  /// Override: `flutter run --dart-define=GYM_CYCLES_BASE=https://your-host/`
  static const String gymCyclesBaseUrl = String.fromEnvironment(
    'GYM_CYCLES_BASE',
    defaultValue: 'http://localhost:8080',
  );
}
