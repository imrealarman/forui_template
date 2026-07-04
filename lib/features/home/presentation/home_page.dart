import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';

import 'package:base_flutter/core/routing/routes.dart';
import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/animated_toast_stack/animated_toast_stack_preview.dart';
import 'package:base_flutter/shared/widgets/overflow_actions/overflow_actions_preview.dart';
import 'package:base_flutter/shared/widgets/shine_border/shine_border_preview.dart';
import 'package:base_flutter/shared/widgets/app_text.dart';
import 'package:base_flutter/shared/widgets/base_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return _HomeScaffold(
      pageTitle: l10n.homeTitle,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            AppText(l10n.countLabel(_count)),
            FButton(
              onPress: () => setState(() => _count++),
              suffix: const Icon(FLucideIcons.chevronsUp),
              child: Text(l10n.increase),
            ),
            FButton(
              onPress: () => context.push(AppRoutes.products),
              child: Text(l10n.viewProducts),
            ),
            const AnimatedToastStackPreview(),
            const OverflowActionsPreview(),
            const ShineBorderPreview(),
            FTextField(label: Text('عنوان'), hint: 'عنوان'),
          ],
        ),
      ),
    );
  }
}

class _HomeScaffold extends BasePage {
  const _HomeScaffold({required this.pageTitle, required this.body});

  final String pageTitle;
  final Widget body;

  @override
  String title(BuildContext context) => pageTitle;

  @override
  Widget buildBody(BuildContext context) => body;
}
