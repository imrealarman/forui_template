import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_controller.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_models.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_motion.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AnimatedToastController', () {
    ToastInput input(String label) => ToastInput(
      title: Text(label),
      duration: 5000,
    );

    test('showToast adds toast to state', () {
      final controller = AnimatedToastController(defaultDuration: 4000);
      addTearDown(controller.dispose);

      final id = controller.showToast(input('Hello'));

      expect(controller.state.toasts, hasLength(1));
      expect(controller.state.toasts.single.id, id);
    });

    test('respects limit when showing toasts', () {
      final controller = AnimatedToastController(
        defaultDuration: 4000,
        limit: 2,
        queueGap: Duration.zero,
      );
      addTearDown(controller.dispose);

      controller.showToast(input('one'));
      controller.showToast(input('two'));
      controller.showToast(input('three'));

      expect(controller.state.toasts, hasLength(2));
      expect(_hasToastTitle(controller, 'two'), isTrue);
      expect(_hasToastTitle(controller, 'three'), isTrue);
    });

    test('requestDismiss marks toast as exiting', () {
      final controller = AnimatedToastController(defaultDuration: 4000);
      addTearDown(controller.dispose);

      final id = controller.showToast(input('Exit'));
      controller.requestDismiss(id);

      expect(controller.state.exitingIds, contains(id));
      expect(controller.state.toasts, hasLength(1));
    });

    test('removeToast removes toast and exiting flag', () {
      final controller = AnimatedToastController(defaultDuration: 4000);
      addTearDown(controller.dispose);

      final id = controller.showToast(input('Remove'));
      controller.requestDismiss(id);
      controller.removeToast(id);

      expect(controller.state.toasts, isEmpty);
      expect(controller.state.exitingIds, isEmpty);
    });

    test('clearToasts resets state', () {
      final controller = AnimatedToastController(
        defaultDuration: 4000,
        queueGap: const Duration(milliseconds: 400),
      );
      addTearDown(controller.dispose);

      controller.showToast(input('first'));
      controller.showToast(input('queued'));
      controller.clearToasts();

      expect(controller.state.toasts, isEmpty);
      expect(controller.state.exitingIds, isEmpty);
    });

    test('queues rapid toasts and applies updates before release', () {
      fakeAsync((async) {
        final controller = AnimatedToastController(
          defaultDuration: 4000,
          queueGap: const Duration(milliseconds: 400),
        );
        addTearDown(controller.dispose);

        controller.showToast(input('first'));
        final queuedId = controller.showToast(input('second'));

        expect(controller.state.toasts, hasLength(1));
        expect(_hasToastTitle(controller, 'first'), isTrue);

        controller.updateToast(
          queuedId,
          title: const Text('second-updated'),
        );

        async.elapse(const Duration(milliseconds: 400));

        expect(controller.state.toasts, hasLength(2));
        expect(_hasToastTitle(controller, 'second-updated'), isTrue);
      });
    });

    test('dispose cancels timers and queue without callbacks', () {
      fakeAsync((async) {
        final controller = AnimatedToastController(
          defaultDuration: 1000,
          queueGap: kToastQueueGap,
        );

        controller.showToast(
          ToastInput(title: const Text('a'), duration: 800),
        );
        controller.showToast(
          ToastInput(title: const Text('b'), duration: 800),
        );
        controller.showToast(
          ToastInput(title: const Text('c'), duration: 800),
        );

        controller.dispose();

        expect(
          () => async.elapse(const Duration(seconds: 30)),
          returnsNormally,
        );
      });
    });

    test('provider dispose releases controller', () {
      fakeAsync((async) {
        final container = ProviderContainer();
        addTearDown(container.dispose);

        final controller = container.read(
          animatedToastControllerProvider.notifier,
        );
        controller.showToast(
          ToastInput(title: const Text('provider'), duration: 500),
        );
        controller.showToast(
          ToastInput(title: const Text('queued'), duration: 500),
        );

        container.dispose();

        expect(
          () => async.elapse(const Duration(seconds: 30)),
          returnsNormally,
        );
      });
    });
  });
}

bool _hasToastTitle(AnimatedToastController controller, String label) {
  return controller.state.toasts.any(
    (toast) => toast.title is Text && (toast.title as Text).data == label,
  );
}
