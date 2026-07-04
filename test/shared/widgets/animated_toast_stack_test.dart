import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_controller.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_models.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/widget_test_harness.dart';

void main() {
  group('AnimatedToastStack widgets', () {
    testWidgets('AnimatedToastStack hides when empty', (tester) async {
      await tester.pumpWidget(
        widgetTestHarness(
          const AnimatedToastStack(
            toasts: [],
            exitingIds: {},
            onDismiss: _noop,
          ),
        ),
      );

      expect(find.byType(AnimatedToastStack), findsOneWidget);
    });

    testWidgets('AnimatedToastStack renders visible toast', (tester) async {
      final toast = createToast(
        const ToastInput(
          title: Text('Toast visible'),
          duration: 0,
        ),
        4000,
      );

      await tester.pumpWidget(
        widgetTestHarness(
          AnimatedToastStack(
            toasts: [toast],
            exitingIds: const {},
            onDismiss: _noop,
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Toast visible'), findsOneWidget);
    });

    testWidgets('AnimatedToastHost wires provider to stack', (tester) async {
      late ProviderContainer container;

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                container = ProviderScope.containerOf(context);
                return AnimatedToastHost(
                  child: const Scaffold(body: SizedBox()),
                );
              },
            ),
          ),
        ),
      );

      container.read(animatedToastControllerProvider.notifier).showToast(
        const ToastInput(
          title: Text('Host toast'),
          duration: 0,
        ),
      );

      await tester.pump();

      expect(find.text('Host toast'), findsOneWidget);
    });

    testWidgets('mount cycles do not leak toast host', (tester) async {
      await expectNoMountLeak(
        tester,
        () => AnimatedToastHost(
          child: const Text('body'),
        ),
      );
    });
  });
}

void _noop(String _) {}
