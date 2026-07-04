import 'package:base_flutter/shared/widgets/shine_border/shine_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/widget_test_harness.dart';

void main() {
  group('ShineBorder', () {
    testWidgets('renders child content', (tester) async {
      await tester.pumpWidget(
        widgetTestHarness(
          ShineBorder(
            borderRadius: BorderRadius.circular(12),
            borderWidth: 2,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: const Text('Shine child'),
            ),
          ),
        ),
      );

      expect(find.text('Shine child'), findsOneWidget);
      expect(find.byType(ShineBorder), findsOneWidget);
    });

    testWidgets('animation advances without throwing', (tester) async {
      await tester.pumpWidget(
        widgetTestHarness(
          ShineBorder(
            duration: const Duration(milliseconds: 800),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              color: Colors.white,
              width: 200,
              height: 100,
              alignment: Alignment.center,
              child: const Text('Animated'),
            ),
          ),
          disableAnimations: false,
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Animated'), findsOneWidget);
    });

    testWidgets('respects reduced motion', (tester) async {
      await tester.pumpWidget(
        widgetTestHarness(
          ShineBorder(
            child: Container(
              color: Colors.white,
              child: const Text('Static'),
            ),
          ),
          disableAnimations: true,
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(seconds: 2));

      expect(find.text('Static'), findsOneWidget);
    });

    testWidgets('mount cycles do not leak shine border ticker', (tester) async {
      await expectNoMountLeak(
        tester,
        () => ShineBorder(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            color: Colors.white,
            width: 120,
            height: 60,
          ),
        ),
        cycles: 6,
      );
    });
  });
}
