import 'package:flutter/material.dart';
import 'package:iti_final_project/core/helpers/app_colors.dart';
import 'package:iti_final_project/core/helpers/app_text_styles.dart';
import '../../models/all_products_model.dart';


class ProductItem extends StatefulWidget {
  const ProductItem({super.key, required this.product, this.showAddIcon=false});

  final Product product;
  final bool showAddIcon;

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  width: double.infinity,
                  color: AppColors.greyColor,
                  child: Image.network(
                    widget.product.thumbnail,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Icon(Icons.broken_image, color: Colors.grey, size: 40),
                    ),
                  ),
                ),
              ),
              ///==============Add to Favorite Icon======================
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: (){
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                    child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: Colors.white,
                        size: 24
                    )
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.title,
                    style: AppTextStyles.kText16Black.copyWith(
                        fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Text(
                    '\$ ${widget.product.price}',
                    style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8),
            ///=========Add to Cart icon ====================
            if (widget.showAddIcon)
            Icon(
              Icons.add_circle,
              color: AppColors.primaryColor,
              size: 28,
            ),
          ],
        ),
      ],
    );
  }
}