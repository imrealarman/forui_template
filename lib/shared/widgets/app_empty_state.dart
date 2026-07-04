import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/shared/widgets/app_text.dart';

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.title,
    super.key,
    this.message,
    this.action,
  });

  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(FLucideIcons.inbox, size: 48, color: context.theme.colors.mutedForeground),
            AppText(title, style: context.theme.typography.body.lg),
            if (message != null)
              AppText(
                message!,
                style: context.theme.typography.body.sm.copyWith(
                  color: context.theme.colors.mutedForeground,
                ),
                textAlign: TextAlign.center,
              ),
            if (action != null) action!,
          ],
        ),
      ),
    );
  }
}
