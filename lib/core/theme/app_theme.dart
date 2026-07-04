import 'package:flutter/foundation.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/core/config/app_config.dart';
import 'package:base_flutter/core/theme/app_fonts.dart';

/// Builds the app's light/dark [FThemeData] with customizable typography.
abstract final class AppTheme {
  /// Whether the current platform uses touch-optimized sizing.
  static bool get _touch => const {
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.fuchsia,
  }.contains(defaultTargetPlatform);

  /// The light theme.
  static FThemeData light({AppFont font = AppConfig.font}) => withFont(
    base: _touch ? FThemes.neutral.light.touch : FThemes.neutral.light.desktop,
    font: font,
    touch: _touch,
  );

  /// The dark theme.
  static FThemeData dark({AppFont font = AppConfig.font}) => withFont(
    base: _touch ? FThemes.neutral.dark.touch : FThemes.neutral.dark.desktop,
    font: font,
    touch: _touch,
  );

  /// Applies [font] to an existing Forui theme.
  static FThemeData withFont({
    required FThemeData base,
    AppFont font = AppConfig.font,
    required bool touch,
  }) {
    final typeface = FTypeface.inherit(
      colors: base.colors,
      touch: touch,
      fontFamily: font.family,
      fontFamilyFallback: font.fallbacks,
    );

    return FThemeData(
      colors: base.colors,
      touch: touch,
      debugLabel: base.debugLabel,
      typography: FTypography(display: typeface, body: typeface),
    );
  }
}
