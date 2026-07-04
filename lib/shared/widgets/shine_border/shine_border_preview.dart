import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/app_text.dart';
import 'package:base_flutter/shared/widgets/shine_border/shine_border.dart';

class ShineBorderPreview extends StatelessWidget {
  const ShineBorderPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.theme.colors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        Column(
          spacing: 8,
          children: [
            AppText(
              l10n.shineBorderDemoTitle,
              style: context.theme.typography.body.sm.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            AppText(
              l10n.shineBorderDemoSubtitle,
              style: context.theme.typography.body.xs.copyWith(
                color: colors.mutedForeground,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        ShineBorder(
          borderWidth: 1.5,
          borderRadius: BorderRadius.circular(16),
          shineColor: [
            colors.primary,
            const Color(0xFF8B5CF6),
            const Color(0xFF06B6D4),
          ],
          child: Container(
            width: 280,
            padding: const EdgeInsets.all(20),
            color: colors.background,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                AppText(
                  l10n.shineBorderCardTitle,
                  style: context.theme.typography.body.sm.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                AppText(
                  l10n.shineBorderCardDescription,
                  style: context.theme.typography.body.xs.copyWith(
                    color: colors.mutedForeground,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
