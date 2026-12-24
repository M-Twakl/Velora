import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/product_entity.dart';
import '../widgets/product_item.dart';
import 'details_view.dart';

class ProductsScreen extends StatelessWidget {
  final String? title;
  final List<ProductEntity> products;

  const ProductsScreen({
    super.key,
    this.title,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title ?? 'home.products'.tr(context: context))),
      body: products.isEmpty
          ? Center(child: Text('home.no_products'.tr(context: context)))
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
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
                  child: ProductItem(product: product, showPlus: true),
                );
              },
            ),
    );
  }
}
