import 'package:flutter/widgets.dart';

enum OverflowActionsSize { sm, md }

enum OverflowActionsAxis { horizontal, vertical }

class OverflowActionItem {
  const OverflowActionItem({
    required this.id,
    required this.label,
    this.icon,
    this.onPressed,
    this.disabled = false,
    this.semanticsLabel,
  });

  final String id;
  final Widget label;
  final Widget? icon;
  final VoidCallback? onPressed;
  final bool disabled;
  final String? semanticsLabel;
}

OverflowActionsMetrics overflowActionsMetrics(OverflowActionsSize size) {
  return switch (size) {
    OverflowActionsSize.sm => const OverflowActionsMetrics(
      trackPadding: 4,
      trackRadius: 999,
      groupGap: 4,
      actionHeight: 32,
      actionMinWidth: 32,
      actionGap: 6,
      actionHorizontalPadding: 12,
      toggleSize: 32,
      iconSize: 14,
      labelStyle: OverflowActionsLabelStyle.sm,
    ),
    OverflowActionsSize.md => const OverflowActionsMetrics(
      trackPadding: 6,
      trackRadius: 999,
      groupGap: 6,
      actionHeight: 36,
      actionMinWidth: 36,
      actionGap: 8,
      actionHorizontalPadding: 14,
      toggleSize: 36,
      iconSize: 16,
      labelStyle: OverflowActionsLabelStyle.md,
    ),
  };
}

enum OverflowActionsLabelStyle { sm, md }

class OverflowActionsMetrics {
  const OverflowActionsMetrics({
    required this.trackPadding,
    required this.trackRadius,
    required this.groupGap,
    required this.actionHeight,
    required this.actionMinWidth,
    required this.actionGap,
    required this.actionHorizontalPadding,
    required this.toggleSize,
    required this.iconSize,
    required this.labelStyle,
  });

  final double trackPadding;
  final double trackRadius;
  final double groupGap;
  final double actionHeight;
  final double actionMinWidth;
  final double actionGap;
  final double actionHorizontalPadding;
  final double toggleSize;
  final double iconSize;
  final OverflowActionsLabelStyle labelStyle;

  /// Fixed inner width for the vertical icon rail.
  double get trackWidth => toggleSize;
}
