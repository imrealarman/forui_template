import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/app_text.dart';

class AppErrorView extends StatelessWidget {
  const AppErrorView({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(FLucideIcons.circleAlert, size: 48, color: context.theme.colors.error),
            AppText(
              message,
              style: context.theme.typography.body.md,
              textAlign: TextAlign.center,
            ),
            FButton(onPress: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}
