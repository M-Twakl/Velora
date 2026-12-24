import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/product_entity.dart';
import '../pages/products_view.dart';

class CategoryRow extends StatelessWidget {
  final String title;
  final List<ProductEntity> products;

  const CategoryRow({
    super.key,
    required this.title,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProductsScreen(
                    title: title,
                    products: products,
                  ),
                ),
              );
            },
            child: Text(
              'common.see_all'.tr(context: context),
              style: AppTextStyles.kText14Primary,
            ),
          ),
        ],
      ),
    );
  }
}
