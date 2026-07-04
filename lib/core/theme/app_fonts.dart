/// Central font configuration for the app.
///
/// To change the app-wide font, update [AppFonts.active] only.
abstract final class AppFonts {
  static const iranSans = AppFont(
    family: 'IranSansX',
    assetPath: 'lib/assets/fonts/iran-sans-x-v.ttf',
  );

  /// Swap this value to change typography across the entire app.
  static const AppFont active = iranSans;
}

/// A font family registered in [pubspec.yaml].
final class AppFont {
  const AppFont({
    required this.family,
    required this.assetPath,
    this.fallbacks = const [],
  });

  final String family;
  final String assetPath;
  final List<String> fallbacks;
}
