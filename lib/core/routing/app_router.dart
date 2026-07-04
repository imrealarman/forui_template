import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:base_flutter/core/routing/routes.dart';
import 'package:base_flutter/features/home/presentation/home_page.dart';
import 'package:base_flutter/features/products/presentation/products_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (_, _) => const HomePage(),
      ),
      GoRoute(
        path: AppRoutes.products,
        builder: (_, _) => const ProductsPage(),
      ),
    ],
  );
});
