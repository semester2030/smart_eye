enum Environment {
  dev,
  staging,
  prod;

  bool get isDev => this == Environment.dev;
  bool get isStaging => this == Environment.staging;
  bool get isProd => this == Environment.prod;

  String get name {
    switch (this) {
      case Environment.dev:
        return 'dev';
      case Environment.staging:
        return 'staging';
      case Environment.prod:
        return 'prod';
    }
  }

  String get baseUrl {
    switch (this) {
      case Environment.dev:
        return 'https://dev-api.smarteye.com/api/v1';
      case Environment.staging:
        return 'https://staging-api.smarteye.com/api/v1';
      case Environment.prod:
        return 'https://api.smarteye.com/api/v1';
    }
  }

  static Environment fromString(String value) {
    return Environment.values.firstWhere(
      (env) => env.name == value.toLowerCase(),
      orElse: () => Environment.dev,
    );
  }
}

class EnvironmentConfig {
  static Environment _environment = Environment.dev;

  static Environment get environment => _environment;

  static bool get isDev => _environment.isDev;
  static bool get isStaging => _environment.isStaging;
  static bool get isProd => _environment.isProd;

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static String get baseUrl => _environment.baseUrl;
} 
