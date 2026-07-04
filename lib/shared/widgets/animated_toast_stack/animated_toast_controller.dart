import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_models.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_motion.dart';

class AnimatedToastStackState {
  const AnimatedToastStackState({
    this.toasts = const [],
    this.exitingIds = const {},
  });

  final List<AnimatedToast> toasts;
  final Set<String> exitingIds;

  AnimatedToastStackState copyWith({
    List<AnimatedToast>? toasts,
    Set<String>? exitingIds,
  }) {
    return AnimatedToastStackState(
      toasts: toasts ?? this.toasts,
      exitingIds: exitingIds ?? this.exitingIds,
    );
  }
}

class AnimatedToastController extends StateNotifier<AnimatedToastStackState> {
  AnimatedToastController({
    List<ToastInput> initialToasts = const [],
    this.defaultDuration = 4200,
    this.limit,
    this.queueGap = kToastQueueGap,
  }) : super(
         AnimatedToastStackState(
           toasts: initialToasts
               .map((toast) => createToast(toast, defaultDuration))
               .toList(),
         ),
       ) {
    _syncTimers();
  }

  final int defaultDuration;
  final int? limit;
  final Duration queueGap;

  final Map<String, Timer> _timers = {};
  final Map<String, String> _signatures = {};
  final List<ToastInput> _queue = [];
  Timer? _queueTimer;
  int _lastShownAt = 0;

  String showToast(ToastInput input) {
    final resolved = _resolveInput(input);
    if (_shouldQueue()) {
      _queue.add(resolved);
      _ensureQueuePump();
      return resolved.id!;
    }
    return _commitToast(resolved);
  }

  ToastInput _resolveInput(ToastInput input) {
    if (input.id != null) return input;
    return ToastInput(
      id: nextToastId(),
      title: input.title,
      description: input.description,
      status: input.status,
      icon: input.icon,
      action: input.action,
      duration: input.duration,
      dismissible: input.dismissible,
    );
  }

  bool _shouldQueue() {
    if (_queue.isNotEmpty) return true;

    final hasActive = state.toasts.any(
      (toast) => !state.exitingIds.contains(toast.id),
    );
    if (!hasActive) return false;

    final elapsed = DateTime.now().millisecondsSinceEpoch - _lastShownAt;
    return elapsed < queueGap.inMilliseconds;
  }

  String _commitToast(ToastInput input) {
    final toast = createToast(input, defaultDuration);
    var toasts = [...state.toasts, toast];
    if (limit != null && toasts.length > limit!) {
      toasts = toasts.sublist(toasts.length - limit!);
    }
    _lastShownAt = DateTime.now().millisecondsSinceEpoch;
    state = state.copyWith(toasts: toasts);
    _syncTimers();
    _scheduleQueuePump(fromCommit: true);
    return toast.id;
  }

  void _ensureQueuePump() {
    if (_queue.isEmpty) return;
    if (_queueTimer?.isActive ?? false) return;
    _scheduleQueuePump(fromCommit: false);
  }

  void _scheduleQueuePump({required bool fromCommit}) {
    _queueTimer?.cancel();
    if (_queue.isEmpty) return;

    final delay = fromCommit ? queueGap : _remainingQueueDelay();
    _queueTimer = Timer(delay, _releaseNextQueued);
  }

  Duration _remainingQueueDelay() {
    final elapsed = DateTime.now().millisecondsSinceEpoch - _lastShownAt;
    final remaining = queueGap.inMilliseconds - elapsed;
    return Duration(
      milliseconds: remaining.clamp(0, queueGap.inMilliseconds),
    );
  }

  void _releaseNextQueued() {
    if (_queue.isEmpty) return;
    final next = _queue.removeAt(0);
    _commitToast(next);
  }

  void updateToast(
    String id, {
    Widget? title,
    Widget? description,
    ToastStatus? status,
    Widget? icon,
    AnimatedToastAction? action,
    int? duration,
    bool? dismissible,
  }) {
    final queueIndex = _queue.indexWhere((toast) => toast.id == id);
    if (queueIndex >= 0) {
      final toast = _queue[queueIndex];
      _queue[queueIndex] = ToastInput(
        id: id,
        title: title ?? toast.title,
        description: description ?? toast.description,
        status: status ?? toast.status,
        icon: icon ?? toast.icon,
        action: action ?? toast.action,
        duration: duration ?? toast.duration,
        dismissible: dismissible ?? toast.dismissible,
      );
      return;
    }

    state = state.copyWith(
      toasts: [
        for (final toast in state.toasts)
          if (toast.id == id)
            toast.copyWith(
              title: title,
              description: description,
              status: status,
              icon: icon,
              action: action,
              duration: duration,
              dismissible: dismissible,
              createdAt: duration == null
                  ? toast.createdAt
                  : DateTime.now().millisecondsSinceEpoch,
            )
          else
            toast,
      ],
    );
    _syncTimers();
  }

  /// Starts the exit animation; the toast is removed after it completes.
  void dismissToast(String id) => requestDismiss(id);

  void requestDismiss(String id) {
    if (!state.toasts.any((toast) => toast.id == id)) return;
    if (state.exitingIds.contains(id)) return;

    _cancelTimer(id);
    state = state.copyWith(exitingIds: {...state.exitingIds, id});
  }

  void removeToast(String id) {
    _cancelTimer(id);
    final exitingIds = {...state.exitingIds}..remove(id);
    state = AnimatedToastStackState(
      toasts: state.toasts
          .where((toast) => toast.id != id)
          .toList(growable: false),
      exitingIds: exitingIds,
    );
  }

  void clearToasts() {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
    _signatures.clear();
    _queueTimer?.cancel();
    _queueTimer = null;
    _queue.clear();
    state = const AnimatedToastStackState();
  }

  void _syncTimers() {
    final activeIds = state.toasts.map((toast) => toast.id).toSet();

    for (final id in _timers.keys.toList()) {
      if (!activeIds.contains(id)) {
        _cancelTimer(id);
      }
    }

    for (final toast in state.toasts) {
      final duration = toast.duration;
      final existingSignature = _signatures[toast.id];

      if (duration <= 0) {
        _cancelTimer(toast.id);
        continue;
      }

      final signature = '${toast.createdAt}:$duration';
      if (existingSignature == signature) {
        continue;
      }

      _cancelTimer(toast.id);

      final elapsed = DateTime.now().millisecondsSinceEpoch - toast.createdAt;
      final remaining = Duration(milliseconds: (duration - elapsed).clamp(0, duration));

      _signatures[toast.id] = signature;
      _timers[toast.id] = Timer(remaining, () {
        requestDismiss(toast.id);
      });
    }
  }

  void _cancelTimer(String id) {
    _timers.remove(id)?.cancel();
    _signatures.remove(id);
  }

  @override
  void dispose() {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
    _signatures.clear();
    _queueTimer?.cancel();
    _queue.clear();
    super.dispose();
  }
}

class AnimatedToastStackOptions {
  const AnimatedToastStackOptions({
    this.defaultDuration = 3600,
    this.limit = 5,
    this.queueGap = kToastQueueGap,
  });

  final int defaultDuration;
  final int? limit;
  final Duration queueGap;
}

final animatedToastStackOptionsProvider = Provider<AnimatedToastStackOptions>(
  (_) => const AnimatedToastStackOptions(),
);

final animatedToastControllerProvider =
    StateNotifierProvider<AnimatedToastController, AnimatedToastStackState>((
      ref,
    ) {
      final options = ref.watch(animatedToastStackOptionsProvider);
      return AnimatedToastController(
        defaultDuration: options.defaultDuration,
        limit: options.limit,
        queueGap: options.queueGap,
      );
    });

final toastPositionProvider = StateProvider<ToastPosition>(
  (_) => ToastPosition.bottomRight,
);
