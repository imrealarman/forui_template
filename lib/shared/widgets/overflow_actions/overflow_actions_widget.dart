import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/shared/widgets/overflow_actions/overflow_actions_models.dart';
import 'package:base_flutter/shared/widgets/overflow_actions/overflow_actions_motion.dart';

/// Connected pill rail for primary actions that springs open to reveal extras.
///
/// Port of [beUI Overflow Actions](https://beui.dev/components/blocks/overflow-actions).
class OverflowActions extends StatefulWidget {
  const OverflowActions({
    required this.primaryActions,
    required this.overflowActions,
    this.expanded,
    this.defaultExpanded = false,
    this.onExpandedChange,
    this.onAction,
    this.collapseOnAction = false,
    this.axis = OverflowActionsAxis.horizontal,
    this.size = OverflowActionsSize.md,
    this.openLabel = 'Show extra actions',
    this.closeLabel = 'Hide extra actions',
    super.key,
  });

  final List<OverflowActionItem> primaryActions;
  final List<OverflowActionItem> overflowActions;
  final bool? expanded;
  final bool defaultExpanded;
  final ValueChanged<bool>? onExpandedChange;
  final ValueChanged<OverflowActionItem>? onAction;
  final bool collapseOnAction;
  final OverflowActionsAxis axis;
  final OverflowActionsSize size;
  final String openLabel;
  final String closeLabel;

  @override
  State<OverflowActions> createState() => _OverflowActionsState();
}

class _OverflowActionsState extends State<OverflowActions>
    with TickerProviderStateMixin {
  late bool _internalExpanded;
  late final AnimationController _shellController;
  late final AnimationController _toggleIconController;

  bool get _isExpanded => widget.expanded ?? _internalExpanded;
  bool get _isHorizontal => widget.axis == OverflowActionsAxis.horizontal;

  @override
  void initState() {
    super.initState();
    _internalExpanded = widget.defaultExpanded;
    final initial = _isExpanded;
    _shellController = AnimationController(vsync: this, value: initial ? 1 : 0);
    _toggleIconController = AnimationController(
      vsync: this,
      duration: kOverflowIconDuration,
      value: initial ? 1 : 0,
    );
  }

  @override
  void didUpdateWidget(covariant OverflowActions oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.expanded != null && widget.expanded != oldWidget.expanded) {
      _animateTo(widget.expanded!, notify: false);
    }
  }

  @override
  void dispose() {
    _shellController.dispose();
    _toggleIconController.dispose();
    super.dispose();
  }

  Future<void> _animateTo(bool value, {required bool notify}) async {
    if (_shellController.value == (value ? 1 : 0) &&
        _toggleIconController.value == (value ? 1 : 0) &&
        _isExpanded == value) {
      return;
    }

    if (widget.expanded == null) {
      setState(() => _internalExpanded = value);
    }
    if (notify) {
      widget.onExpandedChange?.call(value);
    }

    if (MediaQuery.disableAnimationsOf(context)) {
      _shellController.value = value ? 1 : 0;
      _toggleIconController.value = value ? 1 : 0;
      return;
    }

    final shellFuture = _shellController.animateWith(
      SpringSimulation(
        kOverflowShellSpring,
        _shellController.value,
        value ? 1 : 0,
        0,
      ),
    );
    final iconFuture = _toggleIconController.animateTo(
      value ? 1 : 0,
      duration: kOverflowIconDuration,
      curve: kOverflowEaseOut,
    );

    try {
      await Future.wait([shellFuture, iconFuture]);
    } on TickerCanceled {
      // Disposed mid-animation.
    }
  }

  void _toggleExpanded() {
    final next = !_isExpanded;
    if (widget.expanded != null) {
      widget.onExpandedChange?.call(next);
      _animateTo(next, notify: false);
      return;
    }
    _animateTo(next, notify: true);
  }

  void _handleAction(OverflowActionItem item) {
    if (item.disabled) return;
    item.onPressed?.call();
    widget.onAction?.call(item);
    if (widget.collapseOnAction && _isExpanded) {
      if (widget.expanded != null) {
        widget.onExpandedChange?.call(false);
      } else {
        _animateTo(false, notify: true);
      }
    }
  }

  Widget _buildOverflowSection({
    required OverflowActionsMetrics metrics,
    required FColors colors,
    required FTypography typography,
    required bool reduceMotion,
    required bool iconOnly,
    required double gap,
  }) {
    if (widget.overflowActions.isEmpty) {
      return const SizedBox.shrink();
    }

    final group = _ActionGroup(
      axis: widget.axis,
      items: widget.overflowActions,
      metrics: metrics,
      colors: colors,
      typography: typography,
      reduceMotion: reduceMotion,
      iconOnly: iconOnly,
      onAction: _handleAction,
    );

    return SizeTransition(
      sizeFactor: _shellController,
      axis: _isHorizontal ? Axis.horizontal : Axis.vertical,
      alignment: _isHorizontal
          ? AlignmentDirectional.centerStart
          : Alignment.topCenter,
      child: Padding(
        padding: _isHorizontal
            ? EdgeInsetsDirectional.only(start: gap)
            : EdgeInsets.only(top: gap),
        child: group,
      ),
    );
  }

  Widget _buildTrack({
    required OverflowActionsMetrics metrics,
    required FColors colors,
    required FTypography typography,
    required bool reduceMotion,
    required bool iconOnly,
    required double gap,
  }) {
    return Flex(
      direction: _isHorizontal ? Axis.horizontal : Axis.vertical,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _ActionGroup(
          axis: widget.axis,
          items: widget.primaryActions,
          metrics: metrics,
          colors: colors,
          typography: typography,
          reduceMotion: reduceMotion,
          iconOnly: iconOnly,
          onAction: _handleAction,
        ),
        _buildOverflowSection(
          metrics: metrics,
          colors: colors,
          typography: typography,
          reduceMotion: reduceMotion,
          iconOnly: iconOnly,
          gap: gap,
        ),
        _AxisGap(axis: widget.axis, size: metrics.groupGap),
        _ToggleButton(
          expanded: _isExpanded,
          metrics: metrics,
          colors: colors,
          openLabel: widget.openLabel,
          closeLabel: widget.closeLabel,
          reduceMotion: reduceMotion,
          onPressed: _toggleExpanded,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = theme.colors;
    final metrics = overflowActionsMetrics(widget.size);
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final gap = _shellController.value > 0 ? metrics.groupGap : 0.0;
    final iconOnly = widget.axis == OverflowActionsAxis.vertical;
    final trackWidth = metrics.trackWidth;

    return AnimatedBuilder(
      animation: Listenable.merge([_shellController, _toggleIconController]),
      builder: (context, child) {
        final trackContent = _buildTrack(
          metrics: metrics,
          colors: colors,
          typography: theme.typography,
          reduceMotion: reduceMotion,
          iconOnly: iconOnly,
          gap: gap,
        );

        final body = _isHorizontal
            ? SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.hardEdge,
                physics: const ClampingScrollPhysics(),
                child: trackContent,
              )
            : SizedBox(
                width: trackWidth,
                child: trackContent,
              );

        return Material(
          color: colors.background,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(metrics.trackRadius),
            side: BorderSide(color: colors.border),
          ),
          child: Padding(
            padding: EdgeInsets.all(metrics.trackPadding),
            child: body,
          ),
        );
      },
    );
  }
}

class _AxisGap extends StatelessWidget {
  const _AxisGap({required this.axis, required this.size});

  final OverflowActionsAxis axis;
  final double size;

  @override
  Widget build(BuildContext context) {
    return axis == OverflowActionsAxis.horizontal
        ? SizedBox(width: size)
        : SizedBox(height: size);
  }
}

class _ActionGroup extends StatelessWidget {
  const _ActionGroup({
    required this.axis,
    required this.items,
    required this.metrics,
    required this.colors,
    required this.typography,
    required this.reduceMotion,
    required this.onAction,
    this.iconOnly = false,
  });

  final OverflowActionsAxis axis;
  final List<OverflowActionItem> items;
  final OverflowActionsMetrics metrics;
  final FColors colors;
  final FTypography typography;
  final bool reduceMotion;
  final ValueChanged<OverflowActionItem> onAction;
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: axis == OverflowActionsAxis.horizontal
          ? Axis.horizontal
          : Axis.vertical,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: metrics.groupGap,
      children: [
        for (final item in items)
          _ActionButton(
            item: item,
            metrics: metrics,
            colors: colors,
            typography: typography,
            reduceMotion: reduceMotion,
            iconOnly: iconOnly,
            onPressed: () => onAction(item),
          ),
      ],
    );
  }
}

class _ActionButton extends StatefulWidget {
  const _ActionButton({
    required this.item,
    required this.metrics,
    required this.colors,
    required this.typography,
    required this.reduceMotion,
    required this.onPressed,
    this.iconOnly = false,
  });

  final OverflowActionItem item;
  final OverflowActionsMetrics metrics;
  final FColors colors;
  final FTypography typography;
  final bool reduceMotion;
  final VoidCallback onPressed;
  final bool iconOnly;

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final metrics = widget.metrics;
    final iconOnly = widget.iconOnly && item.icon != null;
    final labelStyle = switch (metrics.labelStyle) {
      OverflowActionsLabelStyle.sm => widget.typography.body.xs.copyWith(
        fontWeight: FontWeight.w500,
        color: widget.colors.foreground,
      ),
      OverflowActionsLabelStyle.md => widget.typography.body.sm.copyWith(
        fontWeight: FontWeight.w500,
        color: widget.colors.foreground,
      ),
    };

    final scale = widget.reduceMotion || item.disabled
        ? 1.0
        : _pressed
        ? kOverflowActionTapScale
        : _hovered
        ? kOverflowActionHoverScale
        : 1.0;

    final buttonExtent = iconOnly ? metrics.trackWidth : metrics.actionHeight;

    Widget content;
    if (iconOnly) {
      content = IconTheme(
        data: IconThemeData(
          size: metrics.iconSize,
          color: widget.colors.foreground,
        ),
        child: item.icon!,
      );
    } else {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        spacing: metrics.actionGap,
        children: [
          if (item.icon != null)
            IconTheme(
              data: IconThemeData(
                size: metrics.iconSize,
                color: widget.colors.foreground,
              ),
              child: item.icon!,
            ),
          DefaultTextStyle(
            style: labelStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
            child: item.label,
          ),
        ],
      );
    }

    final shape = iconOnly ? const CircleBorder() : const StadiumBorder();

    final button = SizedBox(
      width: iconOnly ? buttonExtent : null,
      height: metrics.actionHeight,
      child: Transform.scale(
        scale: scale,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Semantics(
            button: true,
            enabled: !item.disabled,
            label: item.semanticsLabel,
            child: Material(
              color: widget.colors.background,
              elevation: 0,
              shape: shape,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: item.disabled ? null : widget.onPressed,
                onHighlightChanged: (value) =>
                    setState(() => _pressed = value),
                customBorder: shape,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: iconOnly
                        ? 0
                        : metrics.actionHorizontalPadding,
                  ),
                  child: Center(child: content),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (iconOnly && item.semanticsLabel != null) {
      return Tooltip(
        message: item.semanticsLabel!,
        child: button,
      );
    }

    return button;
  }
}

class _ToggleButton extends StatefulWidget {
  const _ToggleButton({
    required this.expanded,
    required this.metrics,
    required this.colors,
    required this.openLabel,
    required this.closeLabel,
    required this.reduceMotion,
    required this.onPressed,
  });

  final bool expanded;
  final OverflowActionsMetrics metrics;
  final FColors colors;
  final String openLabel;
  final String closeLabel;
  final bool reduceMotion;
  final VoidCallback onPressed;

  @override
  State<_ToggleButton> createState() => _ToggleButtonState();
}

class _ToggleButtonState extends State<_ToggleButton> {
  bool _pressed = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final scale = widget.reduceMotion
        ? 1.0
        : _pressed
        ? kOverflowToggleTapScale
        : _hovered
        ? kOverflowToggleHoverScale
        : 1.0;

    return SizedBox(
      width: widget.metrics.toggleSize,
      height: widget.metrics.toggleSize,
      child: Transform.scale(
        scale: scale,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Semantics(
            button: true,
            expanded: widget.expanded,
            label: widget.expanded ? widget.closeLabel : widget.openLabel,
            child: Material(
              color: widget.colors.primary,
              elevation: 0,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: widget.onPressed,
                onHighlightChanged: (value) => setState(() => _pressed = value),
                customBorder: const CircleBorder(),
                child: Center(
                  child: AnimatedSwitcher(
                    duration: widget.reduceMotion
                        ? Duration.zero
                        : kOverflowIconDuration,
                    switchInCurve: kOverflowEaseOut,
                    switchOutCurve: kOverflowEaseOut,
                    transitionBuilder: (child, animation) {
                      final curved = CurvedAnimation(
                        parent: animation,
                        curve: kOverflowEaseOut,
                      );
                      return FadeTransition(
                        opacity: curved,
                        child: child,
                      );
                    },
                    child: Icon(
                      key: ValueKey(widget.expanded),
                      widget.expanded
                          ? FLucideIcons.x
                          : FLucideIcons.ellipsis,
                      size: widget.metrics.iconSize,
                      color: widget.colors.primaryForeground,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
