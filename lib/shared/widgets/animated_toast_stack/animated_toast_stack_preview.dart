import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_stack.dart';
import 'package:base_flutter/shared/widgets/app_text.dart';

/// Demo matching beUI's Animated Toast Stack preview.
class AnimatedToastStackPreview extends ConsumerWidget {
  const AnimatedToastStackPreview({super.key});

  static const _positions = ToastPosition.values;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final position = ref.watch(toastPositionProvider);
    final controller = ref.read(animatedToastControllerProvider.notifier);

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 24,
      children: [
        Column(
          spacing: 8,
          children: [
            AppText(
              l10n.toastDemoTitle,
              style: context.theme.typography.body.sm.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            AppText(
              l10n.toastDemoSubtitle,
              style: context.theme.typography.body.xs.copyWith(
                color: context.theme.colors.mutedForeground,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            FButton(
              onPress: () => _openPromiseToast(ref, l10n),
              prefix: const Icon(FLucideIcons.loaderCircle, size: 14),
              child: Text(l10n.toastPromise),
            ),
            FButton(
              onPress: () => controller.showToast(
                ToastInput(
                  status: ToastStatus.success,
                  title: Text(l10n.toastSuccessTitle),
                  description: Text(l10n.toastSuccessDescription),
                ),
              ),
              prefix: const Icon(FLucideIcons.check, size: 14),
              child: Text(l10n.toastSuccess),
            ),
            FButton(
              onPress: () => controller.showToast(
                ToastInput(
                  status: ToastStatus.error,
                  title: Text(l10n.toastErrorTitle),
                  description: Text(l10n.toastErrorDescription),
                ),
              ),
              prefix: const Icon(FLucideIcons.x, size: 14),
              child: Text(l10n.toastError),
            ),
            FButton(
              variant: FButtonVariant.ghost,
              onPress: controller.clearToasts,
              child: Text(l10n.toastClear),
            ),
          ],
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          alignment: WrapAlignment.center,
          children: [
            for (final option in _positions)
              FButton(
                variant: position == option
                    ? FButtonVariant.primary
                    : FButtonVariant.ghost,
                onPress: () {
                  ref.read(toastPositionProvider.notifier).state = option;
                  controller.showToast(
                    ToastInput(
                      status: ToastStatus.info,
                      title: Text(l10n.toastPositionChangedTitle),
                      description: Text(
                        l10n.toastPositionChangedDescription(
                          toastPositionLabel(option),
                        ),
                      ),
                    ),
                  );
                },
                child: Text(toastPositionLabel(option)),
              ),
          ],
        ),
      ],
    );
  }

  void _openPromiseToast(WidgetRef ref, AppLocalizations l10n) {
    final controller = ref.read(animatedToastControllerProvider.notifier);
    final id = controller.showToast(
      ToastInput(
        status: ToastStatus.loading,
        title: Text(l10n.toastPromiseTitle),
        description: Text(l10n.toastPromiseDescription),
        duration: 0,
      ),
    );

    Future.delayed(const Duration(milliseconds: 1800), () {
      controller.updateToast(
        id,
        title: Text(l10n.toastPromiseCompleteTitle),
        description: Text(l10n.toastPromiseCompleteDescription),
        status: ToastStatus.success,
        duration: 3200,
      );
    });
  }
}
