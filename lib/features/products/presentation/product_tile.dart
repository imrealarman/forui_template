import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

import 'package:base_flutter/features/products/data/product.dart';
import 'package:base_flutter/l10n/app_localizations.dart';
import 'package:base_flutter/shared/widgets/app_list_view.dart';
import 'package:base_flutter/shared/widgets/app_text.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CachedNetworkImage(
          imageUrl: product.thumbnailUrl,
          width: 48,
          height: 48,
          fit: BoxFit.cover,
          placeholder: (_, __) => const SizedBox(
            width: 48,
            height: 48,
            child: Center(child: FCircularProgress()),
          ),
          errorWidget: (_, __, ___) => Icon(
            FLucideIcons.imageOff,
            color: context.theme.colors.mutedForeground,
          ),
        ),
      ),
      title: AppText(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: AppText(l10n.productPrice('${product.price}')),
    );
  }
}
