import 'package:flutter/material.dart';
import 'package:iti_final_project/core/helpers/app_colors.dart';
import 'package:iti_final_project/core/helpers/app_text_styles.dart';
import 'package:iti_final_project/features/widgets/details_image.dart';
import 'package:iti_final_project/features/widgets/size_box.dart';
import '../../../../../models/all_products_model.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, required this.product});

  final Product product;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  String selectedSize = '8';
  final List<String> availableSizes = ['8', '10', '38', '40'];

  @override
  Widget build(BuildContext context) {
    final String category = widget.product.category.toLowerCase();
    final bool hasSizes =
        category.contains('shoes') ||
        category.contains('shoes') ||
        category.contains('shoes') ||
        category.contains('shoes');

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          border: Border(
            top: BorderSide(color: AppColors.greyShade200, width: 1),
          ),
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  child: Text('Buy Now', style: AppTextStyles.kText16White),
                ),
              ),
              SizedBox(width: 15),
              Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.shopping_bag_rounded, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailsImage(image: widget.product.thumbnail),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.title,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.blackColor,
                          ),
                        ),
                      ),
                      Text(
                        '\$ ${widget.product.price}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, color: AppColors.goldColor, size: 20),
                      SizedBox(width: 5),
                      Text(
                        widget.product.rating.toString(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 5),
                      Text(
                        '( ${widget.product.reviews.length} Reviews)',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25),
                  Text('Description', style: AppTextStyles.kText18Black),
                  SizedBox(height: 10),
                  Text(
                    widget.product.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                  SizedBox(height: 25),
                  if (hasSizes) ...[
                    Text('Size', style: AppTextStyles.kText18Black),
                    Row(
                      children: availableSizes.map((size) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10.0),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSize = size;
                              });
                            },
                            child: SizeBox(
                              size: size,
                              isSelected: selectedSize == size,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
