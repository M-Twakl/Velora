import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../cart/domain/entities/cart_entity.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../orders/presentation/pages/checkout_view.dart';
import '../../domain/entities/product_entity.dart';
import '../widgets/details_image.dart';
import '../widgets/size_box.dart';

class DetailsScreen extends StatefulWidget {
  final ProductEntity product;

  const DetailsScreen({super.key, required this.product});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  static const List<String> _shoeSizes = ['38', '40', '42', '44'];
  static const List<String> _apparelSizes = ['S', 'M', 'L', 'XL'];

  String? _selectedSize;

  List<String> get _sizesForProduct {
    final cat = widget.product.category.toLowerCase();
    if (cat.contains('shoes') || cat.contains('footwear')) {
      return _shoeSizes;
    }
    if (cat.contains('shirt') ||
        cat.contains('dress') ||
        cat.contains('top') ||
        cat.contains('clothing')) {
      return _apparelSizes;
    }
    return const [];
  }

  @override
  void initState() {
    super.initState();
    final sizes = _sizesForProduct;
    if (sizes.isNotEmpty) {
      _selectedSize = sizes.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final sizes = _sizesForProduct;
    final theme = Theme.of(context);

    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    final item = CartItemEntity(
                      productId: product.id,
                      title: product.title,
                      price: product.price,
                      quantity: 1,
                      thumbnail: product.thumbnail,
                      selectedSize: _selectedSize,
                    );
                    final subtotal = item.lineTotal;
                    final shipping = subtotal > 200 ? 0.0 : 15.0;
                    final tax = subtotal * 0.05;
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CheckoutScreen(
                          items: [item],
                          subtotal: subtotal,
                          shippingFee: shipping,
                          tax: tax,
                          total: subtotal + shipping + tax,
                        ),
                      ),
                    );
                  },
                  child: Text('details.buy_now'.tr(context: context)),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: IconButton(
                  tooltip: 'details.add_to_cart'.tr(context: context),
                  padding: const EdgeInsets.all(14),
                  icon: const Icon(
                    Icons.shopping_bag_outlined,
                    color: AppColors.primaryColor,
                  ),
                  onPressed: () async {
                    final ok = await context.read<CartCubit>().addToCart(
                      product: product,
                      selectedSize: _selectedSize,
                    );
                    if (ok && context.mounted) {
                      showSnackBar(
                        msg: 'details.added_to_cart'.tr(context: context),
                        type: AnimatedSnackBarType.success,
                        context: context,
                      );
                    }
                  },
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
            DetailsImage(product: product),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.title,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: AppColors.goldColor,
                        size: 20,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        product.rating.toStringAsFixed(1),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color:
                              (product.stock > 0
                                      ? AppColors.babyBlue
                                      : AppColors.redColor)
                                  .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          product.stock > 0
                              ? 'details.in_stock'.tr(context: context)
                              : 'details.out_of_stock'.tr(context: context),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: product.stock > 0
                                ? AppColors.babyBlue
                                : AppColors.redColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (product.brand != null && product.brand!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      '${'details.brand'.tr(context: context)}: ${product.brand}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.greyColor,
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Text(
                    'details.description'.tr(context: context),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.description,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                  if (sizes.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(
                      'details.size'.tr(context: context),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: sizes
                          .map(
                            (size) => SizeBox(
                              size: size,
                              isSelected: _selectedSize == size,
                              onTap: () => setState(() => _selectedSize = size),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    'details.reviews'.tr(context: context),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (product.reviews.isEmpty)
                    Text(
                      'details.no_reviews'.tr(context: context),
                      style: const TextStyle(color: AppColors.greyColor),
                    )
                  else
                    ...product.reviews.map(
                      (r) => Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                r.reviewerName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: AppColors.goldColor,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text('${r.rating}'),
                                ],
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(r.comment),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
