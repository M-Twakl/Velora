import 'package:flutter/material.dart';
import 'package:iti_final_project/core/helpers/app_text_styles.dart';
import 'package:iti_final_project/features/home_nav/products/products_view.dart';
import 'package:iti_final_project/models/all_products_model.dart';


class CategoryRow extends StatelessWidget {
  const CategoryRow({super.key, required this.title, required this.products});

  final String title;
  final List<Product> products;


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.kText20Black),
        GestureDetector(
          onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ProductsScreen(products: products),
              )
          ),
          child: Text('See All', style: AppTextStyles.kText14Primary),
        ),
      ],
    );
  }
}
