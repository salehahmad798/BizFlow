enum AppEnvironment { development, staging, production }

class AppConfig {
  AppConfig._();

  static AppEnvironment environment = AppEnvironment.development;

  static String get apiBaseUrl {
    switch (environment) {
      case AppEnvironment.development:
        return 'https://dev-api.bizflow.app/v1';
      case AppEnvironment.staging:
        return 'https://staging-api.bizflow.app/v1';
      case AppEnvironment.production:
        return 'https://api.bizflow.app/v1';
    }
  }

  static const Duration apiTimeout = Duration(seconds: 30);
  static const int apiMaxRetries = 3;
  static const int paginationLimit = 20;
}
