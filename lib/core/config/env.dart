/// Runtime environment for the app.
enum AppEnv {
  dev,
  staging,
  prod;

  static AppEnv fromString(String value) => switch (value) {
    'staging' => AppEnv.staging,
    'prod' => AppEnv.prod,
    _ => AppEnv.dev,
  };

  bool get isDev => this == AppEnv.dev;
  bool get isProd => this == AppEnv.prod;
}
