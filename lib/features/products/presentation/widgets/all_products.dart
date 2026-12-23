import 'package:flutter/material.dart';
import '../../domain/entities/product_entity.dart';
import '../pages/details_view.dart';
import 'product_item.dart';

class AllProducts extends StatelessWidget {
  final List<ProductEntity> products;

  const AllProducts({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 215,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: products.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final product = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DetailsScreen(product: product),
                ),
              );
            },
            child: SizedBox(
              width: 165,
              child: ProductItem(product: product, showPlus: true),
            ),
          );
        },
      ),
    );
  }
}
