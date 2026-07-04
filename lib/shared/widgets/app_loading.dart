import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/app_text.dart';

class AppLoading extends StatelessWidget {
  const AppLoading({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          const FCircularProgress(),
          AppText(message ?? l10n.loading),
        ],
      ),
    );
  }
}
