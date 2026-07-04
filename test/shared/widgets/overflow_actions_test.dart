import 'package:base_flutter/shared/widgets/overflow_actions/overflow_actions_models.dart';
import 'package:base_flutter/shared/widgets/overflow_actions/overflow_actions_widget.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/widget_test_harness.dart';

void main() {
  group('OverflowActions', () {
    List<OverflowActionItem> primary() => [
      OverflowActionItem(
        id: 'preview',
        label: const Text('Preview'),
        icon: const Icon(FLucideIcons.eye),
        semanticsLabel: 'Preview',
      ),
      OverflowActionItem(
        id: 'pin',
        label: const Text('Pin'),
        icon: const Icon(FLucideIcons.pin),
        semanticsLabel: 'Pin',
      ),
    ];

    List<OverflowActionItem> overflow() => [
      OverflowActionItem(
        id: 'branch',
        label: const Text('Branch'),
        icon: const Icon(FLucideIcons.gitBranch),
        semanticsLabel: 'Branch',
      ),
    ];

    testWidgets('renders horizontal primary action labels', (tester) async {
      await tester.pumpWidget(
        widgetTestHarness(
          OverflowActions(
            primaryActions: primary(),
            overflowActions: overflow(),
          ),
        ),
      );

      expect(find.text('Preview'), findsOneWidget);
      expect(find.text('Pin'), findsOneWidget);
    });

    testWidgets('controlled expand toggles overflow section', (tester) async {
      await tester.pumpWidget(
        widgetTestHarness(
          _ControlledOverflow(
            primaryActions: primary(),
            overflowActions: overflow(),
          ),
          disableAnimations: false,
        ),
      );
      await tester.pump();

      expect(find.bySemanticsLabel('Open action rail'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Open action rail'));
      await tester.pumpAndSettle();

      expect(find.text('Branch'), findsOneWidget);
      expect(find.bySemanticsLabel('Close action rail'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Close action rail'));
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Open action rail'), findsOneWidget);
    });

    testWidgets('vertical axis uses icon-only actions', (tester) async {
      await tester.pumpWidget(
        widgetTestHarness(
          OverflowActions(
            axis: OverflowActionsAxis.vertical,
            primaryActions: primary(),
            overflowActions: overflow(),
          ),
        ),
      );

      expect(find.text('Preview'), findsNothing);
      expect(find.bySemanticsLabel('Preview'), findsOneWidget);
      expect(find.bySemanticsLabel('Pin'), findsOneWidget);
    });

    testWidgets('onAction fires when primary action tapped', (tester) async {
      OverflowActionItem? tapped;

      await tester.pumpWidget(
        widgetTestHarness(
          OverflowActions(
            primaryActions: [
              OverflowActionItem(
                id: 'preview',
                label: const Text('Preview'),
                onPressed: () {},
              ),
            ],
            overflowActions: const [],
            onAction: (item) => tapped = item,
          ),
        ),
      );

      await tester.tap(find.text('Preview'));
      await tester.pump();

      expect(tapped?.id, 'preview');
    });

    testWidgets('mount cycles do not leak overflow controllers', (tester) async {
      await expectNoMountLeak(
        tester,
        () => OverflowActions(
          primaryActions: primary(),
          overflowActions: overflow(),
        ),
      );
    });
  });
}

class _ControlledOverflow extends StatefulWidget {
  const _ControlledOverflow({
    required this.primaryActions,
    required this.overflowActions,
  });

  final List<OverflowActionItem> primaryActions;
  final List<OverflowActionItem> overflowActions;

  @override
  State<_ControlledOverflow> createState() => _ControlledOverflowState();
}

class _ControlledOverflowState extends State<_ControlledOverflow> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return OverflowActions(
      primaryActions: widget.primaryActions,
      overflowActions: widget.overflowActions,
      expanded: expanded,
      onExpandedChange: (value) => setState(() => expanded = value),
      openLabel: 'Open action rail',
      closeLabel: 'Close action rail',
    );
  }
}
