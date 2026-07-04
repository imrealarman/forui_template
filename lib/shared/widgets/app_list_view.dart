import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

/// Optimized lazy list wrapper. Uses [ListView.builder] under the hood.
class AppListView<T> extends StatelessWidget {
  const AppListView({
    required this.items,
    required this.itemBuilder,
    super.key,
    this.padding,
    this.separator,
    this.controller,
    this.onRefresh,
  });

  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final EdgeInsetsGeometry? padding;
  final Widget? separator;
  final ScrollController? controller;
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    Widget list;
    if (separator != null) {
      list = ListView.separated(
        controller: controller,
        padding: padding,
        itemCount: items.length,
        separatorBuilder: (_, __) => separator!,
        itemBuilder: (context, index) => itemBuilder(context, items[index], index),
      );
    } else {
      list = ListView.builder(
        controller: controller,
        padding: padding,
        itemCount: items.length,
        itemBuilder: (context, index) => itemBuilder(context, items[index], index),
      );
    }

    if (onRefresh != null) {
      return RefreshIndicator(onRefresh: onRefresh!, child: list);
    }

    return list;
  }
}

/// Forui-styled list row for use inside [AppListView] or paginated lists.
class AppListTile extends StatelessWidget {
  const AppListTile({
    required this.title,
    super.key,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return FItem(
      onPress: onTap,
      prefix: leading,
      title: title,
      subtitle: subtitle,
      suffix: trailing,
    );
  }
}
