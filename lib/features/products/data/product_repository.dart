import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:base_flutter/core/config/app_config.dart';
import 'package:base_flutter/core/network/api_client.dart';
import 'package:base_flutter/core/network/providers.dart';
import 'package:base_flutter/features/products/data/product.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository(ref.watch(apiClientProvider));
});

class ProductRepository {
  const ProductRepository(this._client);

  final ApiClient _client;

  Future<List<Product>> fetchPage(int pageKey) async {
    final start = pageKey * AppConfig.pageSize;

    final response = await _client.get<List<dynamic>>(
      '/photos',
      queryParameters: {
        '_start': start,
        '_limit': AppConfig.pageSize,
      },
    );

    final data = response.data ?? [];
    return data
        .cast<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList(growable: false);
  }
}
