import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_controller.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_item.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_models.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_motion.dart';

class AnimatedToastStack extends ConsumerWidget {
  const AnimatedToastStack({
    required this.toasts,
    required this.exitingIds,
    required this.onDismiss,
    this.position = ToastPosition.bottomRight,
    this.placement = ToastPlacement.fixed,
    this.maxVisible = 4,
    super.key,
  });

  final List<AnimatedToast> toasts;
  final Set<String> exitingIds;
  final ValueChanged<String> onDismiss;
  final ToastPosition position;
  final ToastPlacement placement;
  final int maxVisible;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (toasts.isEmpty) {
      return const SizedBox.shrink();
    }

    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final visibleToasts = toasts.length > maxVisible
        ? toasts.sublist(toasts.length - maxVisible)
        : toasts;
    final isBottom = toastStackIsBottom(position);
    final count = visibleToasts.length;
    final stackHeight = kToastEstimatedHeight + (count - 1) * kToastStackPeek;

    final stack = Semantics(
      container: true,
      liveRegion: true,
      child: Material(
        type: MaterialType.transparency,
        child: SizedBox(
          width: MediaQuery.sizeOf(context).width - 32,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 384),
            child: AnimatedSize(
              duration: reduceMotion ? Duration.zero : kToastLayoutDuration,
              curve: kToastEaseOut,
              alignment: isBottom
                  ? Alignment.bottomCenter
                  : Alignment.topCenter,
              child: SizedBox(
                height: stackHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: isBottom
                      ? Alignment.bottomCenter
                      : Alignment.topCenter,
                  children: [
                    for (var index = 0; index < count; index++)
                      _SonnerToastLayer(
                        key: ValueKey(visibleToasts[index].id),
                        toast: visibleToasts[index],
                        index: index,
                        total: count,
                        isBottom: isBottom,
                        reduceMotion: reduceMotion,
                        requestExit: exitingIds.contains(visibleToasts[index].id),
                        onDismiss: () => onDismiss(visibleToasts[index].id),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (placement == ToastPlacement.staticPlacement) {
      return stack;
    }

    return SafeArea(
      child: Align(
        alignment: toastStackAlignment(position),
        child: Padding(
          padding: toastStackPadding(position),
          child: stack,
        ),
      ),
    );
  }
}

class _SonnerToastLayer extends StatelessWidget {
  const _SonnerToastLayer({
    required this.toast,
    required this.index,
    required this.total,
    required this.isBottom,
    required this.reduceMotion,
    required this.requestExit,
    required this.onDismiss,
    super.key,
  });

  final AnimatedToast toast;
  final int index;
  final int total;
  final bool isBottom;
  final bool reduceMotion;
  final bool requestExit;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final distanceFromFront = total - 1 - index;
    final isFront = distanceFromFront == 0;
    final metrics = toastStackMetrics(
      distanceFromFront: distanceFromFront,
      isBottom: isBottom,
    );

    return Positioned(
      left: 0,
      right: 0,
      bottom: isBottom ? 0 : null,
      top: isBottom ? null : 0,
      child: RepaintBoundary(
        child: TweenAnimationBuilder<ToastStackMetrics>(
          duration: reduceMotion ? Duration.zero : kToastLayoutDuration,
          curve: kToastEaseOut,
          tween: ToastStackMetricsTween(end: metrics),
          builder: (context, value, child) {
            return Opacity(
              opacity: value.opacity,
              child: Transform.translate(
                offset: Offset(0, value.offsetY),
                child: Transform.scale(
                  scale: value.scale,
                  alignment: isBottom
                      ? Alignment.bottomCenter
                      : Alignment.topCenter,
                  child: child,
                ),
              ),
            );
          },
          child: IgnorePointer(
            ignoring: !isFront,
            child: AnimatedToastItem(
              toast: toast,
              reduceMotion: reduceMotion,
              interactive: isFront,
              animateEnter: isFront,
              requestExit: requestExit,
              onDismiss: onDismiss,
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedToastHost extends ConsumerWidget {
  const AnimatedToastHost({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stackState = ref.watch(animatedToastControllerProvider);
    final position = ref.watch(toastPositionProvider);

    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        child,
        AnimatedToastStack(
          toasts: stackState.toasts,
          exitingIds: stackState.exitingIds,
          position: position,
          onDismiss: (id) =>
              ref.read(animatedToastControllerProvider.notifier).removeToast(id),
        ),
      ],
    );
  }
}

extension AnimatedToastRefX on WidgetRef {
  AnimatedToastController get toasts => read(animatedToastControllerProvider.notifier);
}

extension AnimatedToastContextX on BuildContext {
  AnimatedToastController get toasts =>
      ProviderScope.containerOf(this).read(animatedToastControllerProvider.notifier);
}
