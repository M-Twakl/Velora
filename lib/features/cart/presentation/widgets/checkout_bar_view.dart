import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/price_row.dart';
import '../../domain/entities/cart_entity.dart';

class CheckoutBar extends StatelessWidget {
  final CartEntity cart;
  final VoidCallback onCheckout;

  const CheckoutBar({
    super.key,
    required this.cart,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.whiteColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PriceRow(
            title: 'cart.subtotal'.tr(context: context),
            amount: '\$${cart.subtotal.toStringAsFixed(2)}',
          ),
          PriceRow(
            title: 'cart.shipping_fee'.tr(context: context),
            amount: cart.shippingFee == 0
                ? 'cart.free'.tr(context: context)
                : '\$${cart.shippingFee.toStringAsFixed(2)}',
          ),
          PriceRow(
            title: 'cart.estimated_tax'.tr(context: context),
            amount: '\$${cart.estimatedTax.toStringAsFixed(2)}',
          ),
          const Divider(height: 16),
          PriceRow(
            title: 'cart.total'.tr(context: context),
            amount: '\$${cart.total.toStringAsFixed(2)}',
            isBold: true,
          ),
          const SizedBox(height: 14),
          AppButton(
            text: 'cart.proceed_to_checkout'.tr(context: context),
            onPressed: onCheckout,
          ),
        ],
      ),
    );
  }
}
