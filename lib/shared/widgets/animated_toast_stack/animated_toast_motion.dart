import 'dart:ui';

import 'package:flutter/animation.dart';

/// Mirrors beUI `EASE_OUT` — cubic-bezier(0.16, 1, 0.3, 1).
const kToastEaseOut = Cubic(0.16, 1, 0.3, 1);

/// Mirrors beUI `STACK_SPRING` — item enter / layout reflow.
const kToastStackSpring = SpringDescription(
  mass: 0.75,
  stiffness: 420,
  damping: 34,
);

const kToastContentDuration = Duration(milliseconds: 280);
const kToastLayoutDuration = Duration(milliseconds: 320);
const kToastExitDuration = Duration(milliseconds: 220);
const kToastExitSlideOffset = 48.0;

/// Minimum time a toast stays front before the next queued toast appears.
const kToastQueueGap = Duration(milliseconds: 400);

const kToastProgressRingSize = 34.0;
const kToastProgressRingStroke = 2.0;

const kToastSwipeOffsetThreshold = 72.0;
const kToastSwipeVelocityThreshold = 520.0;

/// Sonner-style stacked layout constants.
const kToastStackPeek = 14.0;
const kToastStackScaleStep = 0.04;
const kToastEstimatedHeight = 76.0;

/// Visual metrics for a toast in the Sonner stack.
class ToastStackMetrics {
  const ToastStackMetrics({
    required this.offsetY,
    required this.scale,
    required this.opacity,
  });

  final double offsetY;
  final double scale;
  final double opacity;

  static ToastStackMetrics lerp(ToastStackMetrics a, ToastStackMetrics b, double t) {
    return ToastStackMetrics(
      offsetY: lerpDouble(a.offsetY, b.offsetY, t)!,
      scale: lerpDouble(a.scale, b.scale, t)!,
      opacity: lerpDouble(a.opacity, b.opacity, t)!,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ToastStackMetrics &&
      other.offsetY == offsetY &&
      other.scale == scale &&
      other.opacity == opacity;

  @override
  int get hashCode => Object.hash(offsetY, scale, opacity);
}

class ToastStackMetricsTween extends Tween<ToastStackMetrics> {
  ToastStackMetricsTween({super.begin, super.end});

  @override
  ToastStackMetrics lerp(double t) => ToastStackMetrics.lerp(begin!, end!, t);
}

ToastStackMetrics toastStackMetrics({
  required int distanceFromFront,
  required bool isBottom,
}) {
  return ToastStackMetrics(
    offsetY: isBottom
        ? -distanceFromFront * kToastStackPeek
        : distanceFromFront * kToastStackPeek,
    scale: (1 - distanceFromFront * kToastStackScaleStep).clamp(0.88, 1.0),
    opacity: (1 - distanceFromFront * 0.08).clamp(0.72, 1.0),
  );
}
