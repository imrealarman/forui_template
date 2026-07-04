import 'package:flutter/widgets.dart';

enum ToastStatus { neutral, info, loading, success, error }

enum ToastPosition {
  topLeft,
  topCenter,
  topRight,
  bottomLeft,
  bottomCenter,
  bottomRight,
}

enum ToastPlacement { staticPlacement, fixed, absolute }

class AnimatedToastAction {
  const AnimatedToastAction({
    required this.label,
    required this.onClick,
  });

  final Widget label;
  final void Function(AnimatedToast toast) onClick;
}

class AnimatedToast {
  const AnimatedToast({
    required this.id,
    required this.title,
    required this.createdAt,
    this.description,
    this.status = ToastStatus.neutral,
    this.icon,
    this.action,
    this.duration = 4200,
    this.dismissible = true,
  });

  final String id;
  final Widget title;
  final Widget? description;
  final ToastStatus status;
  final Widget? icon;
  final AnimatedToastAction? action;
  final int duration;
  final bool dismissible;
  final int createdAt;

  AnimatedToast copyWith({
    Widget? title,
    Widget? description,
    ToastStatus? status,
    Widget? icon,
    AnimatedToastAction? action,
    int? duration,
    bool? dismissible,
    int? createdAt,
  }) {
    return AnimatedToast(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      icon: icon ?? this.icon,
      action: action ?? this.action,
      duration: duration ?? this.duration,
      dismissible: dismissible ?? this.dismissible,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ToastInput {
  const ToastInput({
    this.id,
    required this.title,
    this.description,
    this.status = ToastStatus.neutral,
    this.icon,
    this.action,
    this.duration,
    this.dismissible = true,
  });

  final String? id;
  final Widget title;
  final Widget? description;
  final ToastStatus status;
  final Widget? icon;
  final AnimatedToastAction? action;
  final int? duration;
  final bool dismissible;
}

int _idSeed = 0;

String nextToastId() =>
    'toast-${DateTime.now().millisecondsSinceEpoch}-${_idSeed++}';

AnimatedToast createToast(ToastInput input, int defaultDuration) {
  return AnimatedToast(
    id: input.id ?? nextToastId(),
    title: input.title,
    description: input.description,
    status: input.status,
    icon: input.icon,
    action: input.action,
    duration: input.duration ?? defaultDuration,
    dismissible: input.dismissible,
    createdAt: DateTime.now().millisecondsSinceEpoch,
  );
}

Alignment toastStackAlignment(ToastPosition position) => switch (position) {
  ToastPosition.topLeft => Alignment.topLeft,
  ToastPosition.topCenter => Alignment.topCenter,
  ToastPosition.topRight => Alignment.topRight,
  ToastPosition.bottomLeft => Alignment.bottomLeft,
  ToastPosition.bottomCenter => Alignment.bottomCenter,
  ToastPosition.bottomRight => Alignment.bottomRight,
};

EdgeInsets toastStackPadding(ToastPosition position) => switch (position) {
  ToastPosition.topLeft => const EdgeInsets.fromLTRB(16, 16, 16, 0),
  ToastPosition.topCenter => const EdgeInsets.fromLTRB(16, 16, 16, 0),
  ToastPosition.topRight => const EdgeInsets.fromLTRB(16, 16, 16, 0),
  ToastPosition.bottomLeft => const EdgeInsets.fromLTRB(16, 0, 16, 24),
  ToastPosition.bottomCenter => const EdgeInsets.fromLTRB(16, 0, 16, 24),
  ToastPosition.bottomRight => const EdgeInsets.fromLTRB(16, 0, 16, 24),
};

bool toastStackIsBottom(ToastPosition position) =>
    position == ToastPosition.bottomLeft ||
    position == ToastPosition.bottomCenter ||
    position == ToastPosition.bottomRight;

String toastPositionLabel(ToastPosition position) => switch (position) {
  ToastPosition.topLeft => 'top-left',
  ToastPosition.topCenter => 'top-center',
  ToastPosition.topRight => 'top-right',
  ToastPosition.bottomLeft => 'bottom-left',
  ToastPosition.bottomCenter => 'bottom-center',
  ToastPosition.bottomRight => 'bottom-right',
};
