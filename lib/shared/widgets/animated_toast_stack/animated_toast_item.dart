import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_models.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_motion.dart';

class AnimatedToastItem extends StatefulWidget {
  const AnimatedToastItem({
    required this.toast,
    required this.onDismiss,
    required this.reduceMotion,
    this.interactive = true,
    this.animateEnter = true,
    this.requestExit = false,
    super.key,
  });

  final AnimatedToast toast;
  final VoidCallback onDismiss;
  final bool reduceMotion;
  final bool interactive;
  final bool animateEnter;
  final bool requestExit;

  @override
  State<AnimatedToastItem> createState() => _AnimatedToastItemState();
}

class _AnimatedToastItemState extends State<AnimatedToastItem>
    with TickerProviderStateMixin {
  late final AnimationController _visibility;
  late final AnimationController _spinController;

  final ValueNotifier<double> _dragOffset = ValueNotifier(0);
  bool _isExiting = false;

  @override
  void initState() {
    super.initState();
    _visibility = AnimationController(vsync: this, value: 0);
    _spinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    if (widget.toast.status == ToastStatus.loading) {
      _spinController.repeat();
    }

    _playEnter();
  }

  @override
  void didUpdateWidget(covariant AnimatedToastItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.toast.status != ToastStatus.loading &&
        widget.toast.status == ToastStatus.loading) {
      _spinController.repeat();
    } else if (oldWidget.toast.status == ToastStatus.loading &&
        widget.toast.status != ToastStatus.loading) {
      _spinController.stop();
    }

    if (!oldWidget.requestExit && widget.requestExit) {
      _playExit();
    }
  }

  Future<void> _playEnter() async {
    if (widget.reduceMotion || !widget.animateEnter) {
      _visibility.value = 1;
      return;
    }

    _visibility.value = 0;
    try {
      await _visibility.animateWith(
        SpringSimulation(kToastStackSpring, 0, 1, 0),
      );
    } on TickerCanceled {
      // Disposed mid-animation.
    }
  }

  Future<void> _playExit() async {
    if (_isExiting) return;
    _isExiting = true;

    if (widget.reduceMotion) {
      widget.onDismiss();
      return;
    }

    await _visibility.animateTo(
      0,
      duration: kToastExitDuration,
      curve: kToastEaseOut,
    );

    if (mounted) {
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _visibility.dispose();
    _spinController.dispose();
    _dragOffset.dispose();
    super.dispose();
  }

  void _handleDragEnd(DragEndDetails details) {
    final offset = _dragOffset.value.abs();
    final velocity = details.velocity.pixelsPerSecond.dx.abs();
    if (offset > kToastSwipeOffsetThreshold ||
        velocity > kToastSwipeVelocityThreshold) {
      _playExit();
      return;
    }
    _dragOffset.value = 0;
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = theme.colors;
    final toast = widget.toast;
    final canDismiss = toast.dismissible && widget.interactive;

    return ListenableBuilder(
      listenable: Listenable.merge([_visibility, _dragOffset]),
      builder: (context, child) {
        final t = widget.reduceMotion || !widget.animateEnter
            ? 1.0
            : _visibility.value.clamp(0.0, 1.0);

        final enterY = widget.animateEnter ? (1 - t) * 22 : 0.0;
        final exitX = _isExiting ? (1 - t) * kToastExitSlideOffset : 0.0;
        final scale = widget.animateEnter ? 0.96 + t * 0.04 : 1.0;

        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(_dragOffset.value + exitX, enterY),
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.bottomCenter,
              child: child,
            ),
          ),
        );
      },
      child: GestureDetector(
        onHorizontalDragUpdate: canDismiss && !widget.reduceMotion
            ? (details) => _dragOffset.value += details.delta.dx
            : null,
        onHorizontalDragEnd: canDismiss ? _handleDragEnd : null,
        child: Material(
          color: Colors.transparent,
          elevation: 0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: colors.border),
              color: colors.background.withValues(alpha: 0.96),
              boxShadow: [
                BoxShadow(
                  color: colors.foreground.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StatusIcon(
                    status: toast.status,
                    duration: toast.duration,
                    createdAt: toast.createdAt,
                    requestExit: widget.requestExit || _isExiting,
                    reduceMotion: widget.reduceMotion,
                    spinController: _spinController,
                    colors: colors,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _MorphingContent(
                          toast: toast,
                          reduceMotion: widget.reduceMotion,
                          titleStyle: theme.typography.body.sm.copyWith(
                            fontWeight: FontWeight.w500,
                            color: colors.foreground,
                          ),
                          descriptionStyle: theme.typography.body.xs.copyWith(
                            color: colors.mutedForeground,
                          ),
                        ),
                        if (toast.action != null) ...[
                          const SizedBox(height: 8),
                          FButton(
                            variant: FButtonVariant.ghost,
                            onPress: () => toast.action!.onClick(toast),
                            child: toast.action!.label,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (canDismiss)
                    FButton(
                      variant: FButtonVariant.ghost,
                      onPress: _playExit,
                      child: Icon(
                        FLucideIcons.x,
                        size: 14,
                        color: colors.mutedForeground,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusIcon extends StatefulWidget {
  const _StatusIcon({
    required this.status,
    required this.duration,
    required this.createdAt,
    required this.requestExit,
    required this.reduceMotion,
    required this.spinController,
    required this.colors,
  });

  final ToastStatus status;
  final int duration;
  final int createdAt;
  final bool requestExit;
  final bool reduceMotion;
  final AnimationController spinController;
  final FColors colors;

  @override
  State<_StatusIcon> createState() => _StatusIconState();
}

class _StatusIconState extends State<_StatusIcon>
    with SingleTickerProviderStateMixin {
  AnimationController? _progressController;

  @override
  void initState() {
    super.initState();
    _syncProgressController();
  }

  @override
  void didUpdateWidget(covariant _StatusIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.createdAt != widget.createdAt) {
      _syncProgressController();
    }
    if (!oldWidget.requestExit && widget.requestExit) {
      _progressController?.stop(canceled: false);
    }
  }

  void _syncProgressController() {
    _progressController?.dispose();
    _progressController = null;

    if (widget.duration <= 0 || widget.reduceMotion) return;

    final now = DateTime.now().millisecondsSinceEpoch;
    final elapsed = (now - widget.createdAt).clamp(0, widget.duration);
    final remaining = widget.duration - elapsed;
    if (remaining <= 0) return;

    final startProgress = remaining / widget.duration;
    _progressController = AnimationController(
      vsync: this,
      value: startProgress,
      duration: Duration(milliseconds: remaining),
    )..reverse();
  }

  @override
  void dispose() {
    _progressController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = _statusStyle(widget.status, widget.colors);
    final showRing = _progressController != null && !widget.requestExit;

    return SizedBox(
      width: kToastProgressRingSize,
      height: kToastProgressRingSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (showRing)
            AnimatedBuilder(
              animation: _progressController!,
              builder: (context, child) {
                return CustomPaint(
                  size: const Size.square(kToastProgressRingSize),
                  painter: _CountdownRingPainter(
                    progress: _progressController!.value,
                    trackColor: style.foreground.withValues(alpha: 0.18),
                    progressColor: style.foreground.withValues(alpha: 0.55),
                    strokeWidth: kToastProgressRingStroke,
                  ),
                );
              },
            ),
          AnimatedContainer(
            duration: kToastContentDuration,
            curve: kToastEaseOut,
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: style.background,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: kToastContentDuration,
                switchInCurve: kToastEaseOut,
                switchOutCurve: kToastEaseOut,
                layoutBuilder: (currentChild, previousChildren) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      ...previousChildren,
                      if (currentChild != null) currentChild,
                    ],
                  );
                },
                transitionBuilder: (child, animation) {
                  final curved = CurvedAnimation(
                    parent: animation,
                    curve: kToastEaseOut,
                  );
                  if (widget.reduceMotion) {
                    return FadeTransition(opacity: curved, child: child);
                  }
                  return FadeTransition(
                    opacity: curved,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(curved),
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.85, end: 1).animate(curved),
                        child: child,
                      ),
                    ),
                  );
                },
                child: KeyedSubtree(
                  key: ValueKey(widget.status),
                  child: widget.status == ToastStatus.loading
                      ? RotationTransition(
                          turns: widget.spinController,
                          child: Icon(
                            FLucideIcons.loaderCircle,
                            size: 14,
                            color: style.foreground,
                          ),
                        )
                      : Icon(
                          _statusIconData(widget.status),
                          size: 14,
                          color: style.foreground,
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountdownRingPainter extends CustomPainter {
  const _CountdownRingPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color trackColor;
  final Color progressColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CountdownRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

class _MorphingContent extends StatelessWidget {
  const _MorphingContent({
    required this.toast,
    required this.reduceMotion,
    required this.titleStyle,
    required this.descriptionStyle,
  });

  final AnimatedToast toast;
  final bool reduceMotion;
  final TextStyle titleStyle;
  final TextStyle descriptionStyle;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: kToastContentDuration,
      switchInCurve: kToastEaseOut,
      switchOutCurve: kToastEaseOut,
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          alignment: AlignmentDirectional.topStart,
          clipBehavior: Clip.none,
          children: [
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },
      transitionBuilder: (child, animation) {
        final curved = CurvedAnimation(parent: animation, curve: kToastEaseOut);
        if (reduceMotion) {
          return FadeTransition(opacity: curved, child: child);
        }
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.15),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
      child: KeyedSubtree(
        key: ValueKey('${toast.id}-${toast.status}-${toast.title.hashCode}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DefaultTextStyle(
              style: titleStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              child: toast.title,
            ),
            if (toast.description != null) ...[
              const SizedBox(height: 2),
              DefaultTextStyle(
                style: descriptionStyle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                child: toast.description!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

IconData _statusIconData(ToastStatus status) => switch (status) {
  ToastStatus.neutral => FLucideIcons.bell,
  ToastStatus.info => FLucideIcons.info,
  ToastStatus.loading => FLucideIcons.loaderCircle,
  ToastStatus.success => FLucideIcons.check,
  ToastStatus.error => FLucideIcons.circleAlert,
};

({Color foreground, Color background}) _statusStyle(
  ToastStatus status,
  FColors colors,
) =>
    switch (status) {
      ToastStatus.neutral => (
        foreground: colors.mutedForeground,
        background: colors.primary.withValues(alpha: 0.05),
      ),
      ToastStatus.info || ToastStatus.loading => (
        foreground: colors.primary,
        background: colors.primary.withValues(alpha: 0.1),
      ),
      ToastStatus.success => (
        foreground: const Color(0xFF059669),
        background: const Color(0xFF10B981).withValues(alpha: 0.1),
      ),
      ToastStatus.error => (
        foreground: colors.error,
        background: colors.error.withValues(alpha: 0.1),
      ),
    };
