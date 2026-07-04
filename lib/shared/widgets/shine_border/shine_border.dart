import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Default shine animation duration (matches the React default of 14s).
const kShineBorderDefaultDuration = Duration(seconds: 14);

/// Animated border shine, ported from Magic UI / shadcn ShineBorder.
///
/// Uses a rotating gradient ring (padding + inner clip) so the highlight
/// travels evenly around all four sides.
class ShineBorder extends StatefulWidget {
  const ShineBorder({
    required this.child,
    this.borderWidth = 1,
    this.duration = kShineBorderDefaultDuration,
    this.shineColor = const [Color(0xFF000000)],
    this.borderRadius = BorderRadius.zero,
    super.key,
  });

  final Widget child;
  final double borderWidth;
  final Duration duration;
  final List<Color> shineColor;
  final BorderRadius borderRadius;

  factory ShineBorder.singleColor({
    required Widget child,
    double borderWidth = 1,
    Duration duration = kShineBorderDefaultDuration,
    Color shineColor = const Color(0xFF000000),
    BorderRadius borderRadius = BorderRadius.zero,
    Key? key,
  }) {
    return ShineBorder(
      borderWidth: borderWidth,
      duration: duration,
      shineColor: [shineColor],
      borderRadius: borderRadius,
      key: key,
      child: child,
    );
  }

  @override
  State<ShineBorder> createState() => _ShineBorderState();
}

class _ShineBorderState extends State<ShineBorder>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _ensureController());
  }

  @override
  void didUpdateWidget(covariant ShineBorder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller?.dispose();
      _controller = null;
      _ensureController();
    }
  }

  void _ensureController() {
    if (!mounted) return;
    if (MediaQuery.disableAnimationsOf(context)) return;

    _controller ??= AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion && _controller != null) {
      _controller!.dispose();
      _controller = null;
    } else if (!reduceMotion && _controller == null) {
      _ensureController();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final innerRadius = _innerBorderRadius(
      widget.borderRadius,
      widget.borderWidth,
    );

    return AnimatedBuilder(
      animation: _controller ?? kAlwaysCompleteAnimation,
      builder: (context, child) {
        final angle = (_controller?.value ?? 0) * 2 * math.pi;

        return Container(
          padding: EdgeInsets.all(widget.borderWidth),
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius,
            gradient: SweepGradient(
              transform: GradientRotation(angle),
              colors: _gradientColors(widget.shineColor),
              stops: _gradientStops(widget.shineColor.length),
            ),
          ),
          child: ClipRRect(
            borderRadius: innerRadius,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

BorderRadius _innerBorderRadius(BorderRadius outer, double inset) {
  return BorderRadius.only(
    topLeft: Radius.circular(math.max(0, outer.topLeft.x - inset)),
    topRight: Radius.circular(math.max(0, outer.topRight.x - inset)),
    bottomLeft: Radius.circular(math.max(0, outer.bottomLeft.x - inset)),
    bottomRight: Radius.circular(math.max(0, outer.bottomRight.x - inset)),
  );
}

List<Color> _gradientColors(List<Color> shineColors) {
  if (shineColors.isEmpty) {
    return const [
      Color(0x00000000),
      Color(0x00000000),
      Color(0xFF000000),
      Color(0x00000000),
      Color(0x00000000),
    ];
  }

  if (shineColors.length == 1) {
    final color = shineColors.first;
    return [
      Colors.transparent,
      Colors.transparent,
      color.withValues(alpha: 0.35),
      color,
      color.withValues(alpha: 0.35),
      Colors.transparent,
      Colors.transparent,
    ];
  }

  return [
    Colors.transparent,
    Colors.transparent,
    for (final color in shineColors) color,
    Colors.transparent,
    Colors.transparent,
  ];
}

List<double> _gradientStops(int colorCount) {
  if (colorCount <= 1) {
    return const [0.0, 0.38, 0.46, 0.5, 0.54, 0.62, 1.0];
  }

  const bandStart = 0.42;
  const bandEnd = 0.58;
  final step = (bandEnd - bandStart) / math.max(colorCount - 1, 1);

  return [
    0.0,
    bandStart - 0.03,
    for (var i = 0; i < colorCount; i++) bandStart + step * i,
    bandEnd + 0.03,
    1.0,
  ];
}
