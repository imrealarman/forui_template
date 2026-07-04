import 'package:base_flutter/core/config/env.dart';
import 'package:base_flutter/core/theme/app_fonts.dart';

/// Central configuration for the app template.
///
/// Change values here when creating a new app from this template.
abstract final class AppConfig {
  static const appName = 'Base Flutter';

  static final env = AppEnv.fromString(
    String.fromEnvironment('APP_ENV', defaultValue: 'dev'),
  );

  static const apiBaseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://jsonplaceholder.typicode.com',
  );

  static const font = AppFonts.iranSans;

  /// Converts Western digits to Persian when locale is `fa`.
  static const usePersianNumbers = true;

  static const pageSize = 20;

  static const requestTimeout = Duration(seconds: 30);
}
