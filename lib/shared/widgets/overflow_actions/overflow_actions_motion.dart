import 'package:flutter/animation.dart';

/// Mirrors beUI overflow-actions shell spring.
const kOverflowShellSpring = SpringDescription(
  mass: 0.85,
  stiffness: 220,
  damping: 17,
);

/// Mirrors beUI `EASE_OUT`.
const kOverflowEaseOut = Cubic(0.16, 1, 0.3, 1);

const kOverflowLayoutDuration = Duration(milliseconds: 320);
const kOverflowIconDuration = Duration(milliseconds: 180);

const kOverflowToggleHoverScale = 1.03;
const kOverflowToggleTapScale = 0.96;
const kOverflowActionHoverScale = 1.008;
const kOverflowActionTapScale = 0.97;
