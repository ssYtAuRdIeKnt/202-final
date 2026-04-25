class AppConfig {
  AppConfig._();

  static const String gymCyclesBaseUrl = String.fromEnvironment(
    'GYM_CYCLES_BASE',
    defaultValue: 'https://gymcycles.onrender.com',
  );
}
