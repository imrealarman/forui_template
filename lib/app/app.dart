import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:forui/forui.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_overlay.dart';
import 'package:base_flutter/core/config/app_config.dart';
import 'package:base_flutter/core/locale/app_locale.dart';
import 'package:base_flutter/core/routing/app_router.dart';
import 'package:base_flutter/core/theme/app_theme.dart';
import 'package:base_flutter/l10n/app_localizations.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final lightTheme = AppTheme.light(font: AppConfig.font);
    final darkTheme = AppTheme.dark(font: AppConfig.font);
    final font = AppConfig.font;

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: AppConfig.appName,
      supportedLocales: AppLocale.supported,
      localeListResolutionCallback: AppLocale.resolve,
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...FLocalizations.localizationsDelegates,
      ],
      themeMode: ThemeMode.system,
      theme: lightTheme.toApproximateMaterialTheme(),
      darkTheme: darkTheme.toApproximateMaterialTheme(),
      routerConfig: router,
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return DefaultTextStyle.merge(
          style: TextStyle(
            fontFamily: font.family,
            fontFamilyFallback: font.fallbacks,
          ),
          child: FTheme(
            data: isDark ? darkTheme : lightTheme,
            child: AnimatedToastHost(
              child: FTooltipGroup(child: child!),
            ),
          ),
        );
      },
    );
  }
}
