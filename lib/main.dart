import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/core/locale/app_locale.dart';
import 'package:base_flutter/core/locale/fpn.dart';
import 'package:base_flutter/core/theme/app_fonts.dart';
import 'package:base_flutter/core/theme/app_theme.dart';
import 'package:base_flutter/l10n/app_localizations.dart';

void main() {
  runApp(const Application());
}

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    final lightTheme = AppTheme.light();
    final darkTheme = AppTheme.dark();
    final font = AppFonts.active;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // No fixed `locale`: the app follows the device/system language and
      // falls back to `AppLocale.fallbackLocale` when it isn't supported.
      supportedLocales: AppLocale.supported,
      localeListResolutionCallback: AppLocale.resolve,
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...FLocalizations.localizationsDelegates,
      ],
      // Follow the phone's light/dark setting.
      themeMode: ThemeMode.system,
      theme: lightTheme.toApproximateMaterialTheme(),
      darkTheme: darkTheme.toApproximateMaterialTheme(),
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return DefaultTextStyle.merge(
          style: TextStyle(
            fontFamily: font.family,
            fontFamilyFallback: font.fallbacks,
          ),
          child: FTheme(
            data: isDark ? darkTheme : lightTheme,
            child: FToaster(child: FTooltipGroup(child: child!)),
          ),
        );
      },
      home: const FScaffold(
        child: Example(),
      ),
    );
  }
}

class Example extends StatefulWidget {
  const Example({super.key});

  @override
  State<Example> createState() => _ExampleState();
}

class _ExampleState extends State<Example> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        mainAxisSize: .min,
        spacing: 10,
        children: [
          Text(fpn(l10n.countLabel(_count))),
          FButton(
            onPress: () => setState(() => _count++),
            suffix: const Icon(FLucideIcons.chevronsUp),
            child: Text(l10n.increase),
          ),
        ],
      ),
    );
  }
}
