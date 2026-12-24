import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';

class EmptyCart extends StatelessWidget {
  final VoidCallback onContinueShopping;

  const EmptyCart({super.key, required this.onContinueShopping});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 110,
              color: AppColors.primaryColor.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 24),
            Text(
              'cart.empty_title'.tr(context: context),
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'cart.empty_subtitle'.tr(context: context),
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.greyColor),
            ),
            const SizedBox(height: 32),
            AppButton(
              text: 'cart.continue_shopping'.tr(context: context),
              onPressed: onContinueShopping,
            ),
          ],
        ),
      ),
    );
  }
}
