import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'package:base_flutter/core/config/app_config.dart';
import 'package:base_flutter/core/error/failure.dart';
import 'package:base_flutter/core/network/api_client.dart';
import 'package:base_flutter/features/products/data/product.dart';
import 'package:base_flutter/features/products/data/product_repository.dart';
import 'package:base_flutter/features/products/presentation/product_tile.dart';
import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/app_empty_state.dart';
import 'package:base_flutter/shared/widgets/app_error_view.dart';
import 'package:base_flutter/shared/widgets/base_page.dart';

class ProductsPage extends ConsumerStatefulWidget {
  const ProductsPage({super.key});

  @override
  ConsumerState<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends ConsumerState<ProductsPage> {
  static const _maxItems = 100;

  late final PagingController<int, Product> _pagingController;

  @override
  void initState() {
    super.initState();
    _pagingController = PagingController(firstPageKey: 0);
    _pagingController.addPageRequestListener(_fetchPage);
  }

  Future<void> _fetchPage(int pageKey) async {
    try {
      final items = await ref.read(productRepositoryProvider).fetchPage(pageKey);
      final loaded = (pageKey * AppConfig.pageSize) + items.length;
      final isLastPage = items.isEmpty || items.length < AppConfig.pageSize || loaded >= _maxItems;

      if (isLastPage) {
        _pagingController.appendLastPage(items);
      } else {
        _pagingController.appendPage(items, pageKey + 1);
      }
    } on ApiException catch (error) {
      _pagingController.error = error.failure;
    } catch (_) {
      _pagingController.error = const UnknownFailure();
    }
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return _ProductsScaffold(
      pageTitle: l10n.productsTitle,
      onBack: () => context.pop(),
      body: RefreshIndicator(
        onRefresh: () async => _pagingController.refresh(),
        child: PagedListView<int, Product>(
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate(
            itemBuilder: (_, product, __) => ProductTile(product: product),
            firstPageProgressIndicatorBuilder: (_) => const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: FCircularProgress(),
              ),
            ),
            newPageProgressIndicatorBuilder: (_) => const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: FCircularProgress(),
              ),
            ),
            noItemsFoundIndicatorBuilder: (_) => AppEmptyState(
              title: l10n.emptyProductsTitle,
              message: l10n.emptyProductsMessage,
            ),
            firstPageErrorIndicatorBuilder: (_) => AppErrorView(
              message: _errorMessage(context, _pagingController.error),
              onRetry: () => _pagingController.refresh(),
            ),
            newPageErrorIndicatorBuilder: (_) => AppErrorView(
              message: _errorMessage(context, _pagingController.error),
              onRetry: () => _pagingController.retryLastFailedRequest(),
            ),
          ),
        ),
      ),
    );
  }

  String _errorMessage(BuildContext context, Object? error) {
    final l10n = AppLocalizations.of(context)!;
    return switch (error) {
      NetworkFailure() => l10n.errorNetwork,
      Failure(:final message) => message,
      _ => l10n.errorGeneric,
    };
  }
}

class _ProductsScaffold extends BasePage {
  const _ProductsScaffold({
    required this.pageTitle,
    required this.onBack,
    required this.body,
  });

  final String pageTitle;
  final VoidCallback onBack;
  final Widget body;

  @override
  bool get nested => true;

  @override
  String title(BuildContext context) => pageTitle;

  @override
  List<Widget> get prefixes => [
    FHeaderAction(
      icon: const Icon(FLucideIcons.arrowLeft),
      onPress: onBack,
    ),
  ];

  @override
  Widget buildBody(BuildContext context) => body;
}
