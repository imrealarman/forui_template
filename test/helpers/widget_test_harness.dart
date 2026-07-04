import 'package:base_flutter/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';

/// Wraps widgets under test with Forui theme and optional Riverpod scope.
Widget widgetTestHarness(
  Widget child, {
  List<Override> overrides = const [],
  bool disableAnimations = true,
  Size surfaceSize = const Size(400, 800),
}) {
  final theme = AppTheme.light();

  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: theme.toApproximateMaterialTheme(),
      home: MediaQuery(
        data: MediaQueryData(
          size: surfaceSize,
          disableAnimations: disableAnimations,
        ),
        child: FTheme(
          data: theme,
          child: Scaffold(
            body: Center(child: child),
          ),
        ),
      ),
    ),
  );
}

/// Mounts and unmounts [builder] repeatedly to catch ticker/timer leaks.
Future<void> expectNoMountLeak(
  WidgetTester tester,
  Widget Function() builder, {
  int cycles = 4,
}) async {
  for (var i = 0; i < cycles; i++) {
    await tester.pumpWidget(widgetTestHarness(builder()));
    await tester.pump();
    await tester.pumpWidget(
      widgetTestHarness(const SizedBox.shrink()),
    );
    await tester.pump();
  }
}
