import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_stack.dart';
import 'package:base_flutter/shared/widgets/app_text.dart';
import 'package:base_flutter/shared/widgets/overflow_actions/overflow_actions_models.dart';
import 'package:base_flutter/shared/widgets/overflow_actions/overflow_actions_widget.dart';

/// Demo matching beUI's Overflow Actions preview.
class OverflowActionsPreview extends ConsumerStatefulWidget {
  const OverflowActionsPreview({super.key});

  @override
  ConsumerState<OverflowActionsPreview> createState() =>
      _OverflowActionsPreviewState();
}

class _OverflowActionsPreviewState extends ConsumerState<OverflowActionsPreview> {
  bool _expanded = false;
  bool _expandedVertical = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        Column(
          spacing: 8,
          children: [
            AppText(
              l10n.overflowActionsDemoTitle,
              style: context.theme.typography.body.sm.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            AppText(
              l10n.overflowActionsDemoSubtitle,
              style: context.theme.typography.body.xs.copyWith(
                color: context.theme.colors.mutedForeground,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        OverflowActions(
          primaryActions: _primaryActions(l10n),
          overflowActions: _overflowActions(l10n),
          expanded: _expanded,
          onExpandedChange: (value) => setState(() => _expanded = value),
          openLabel: l10n.overflowActionsOpen,
          closeLabel: l10n.overflowActionsClose,
        ),
        OverflowActions(
          axis: OverflowActionsAxis.vertical,
          primaryActions: _primaryActions(l10n),
          overflowActions: _overflowActions(l10n),
          expanded: _expandedVertical,
          onExpandedChange: (value) => setState(() => _expandedVertical = value),
          openLabel: l10n.overflowActionsOpen,
          closeLabel: l10n.overflowActionsClose,
        ),
      ],
    );
  }

  void _notify(String action) {
    ref.read(animatedToastControllerProvider.notifier).showToast(
      ToastInput(
        status: ToastStatus.info,
        title: Text(action),
      ),
    );
  }

  List<OverflowActionItem> _primaryActions(AppLocalizations l10n) => [
    OverflowActionItem(
      id: 'preview',
      label: Text(l10n.overflowActionPreview),
      icon: const Icon(FLucideIcons.eye),
      semanticsLabel: l10n.overflowActionPreview,
      onPressed: () => _notify(l10n.overflowActionPreview),
    ),
    OverflowActionItem(
      id: 'pin',
      label: Text(l10n.overflowActionPin),
      icon: const Icon(FLucideIcons.pin),
      semanticsLabel: l10n.overflowActionPin,
      onPressed: () => _notify(l10n.overflowActionPin),
    ),
  ];

  List<OverflowActionItem> _overflowActions(AppLocalizations l10n) => [
    OverflowActionItem(
      id: 'branch',
      label: Text(l10n.overflowActionBranch),
      icon: const Icon(FLucideIcons.gitBranch),
      semanticsLabel: l10n.overflowActionBranch,
      onPressed: () => _notify(l10n.overflowActionBranch),
    ),
    OverflowActionItem(
      id: 'schedule',
      label: Text(l10n.overflowActionSchedule),
      icon: const Icon(FLucideIcons.calendarClock),
      semanticsLabel: l10n.overflowActionSchedule,
      onPressed: () => _notify(l10n.overflowActionSchedule),
    ),
  ];
}
