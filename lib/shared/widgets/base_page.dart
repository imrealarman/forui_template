import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

/// Base page with a consistent [FScaffold] + [FHeader] layout.
abstract class BasePage extends StatelessWidget {
  const BasePage({super.key});

  String title(BuildContext context);

  Widget buildBody(BuildContext context);

  bool get nested => false;

  List<Widget> get suffixes => const [];

  List<Widget> get prefixes => const [];

  @override
  Widget build(BuildContext context) {
    final headerTitle = Text(title(context));

    return FScaffold(
      header: nested
          ? FHeader.nested(title: headerTitle, prefixes: prefixes, suffixes: suffixes)
          : FHeader(title: headerTitle, suffixes: suffixes),
      child: buildBody(context),
    );
  }
}
