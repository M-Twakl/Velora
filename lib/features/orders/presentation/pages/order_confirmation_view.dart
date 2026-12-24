import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/order_entity.dart';
import 'orders_view.dart';

class OrderConfirmationScreen extends StatelessWidget {
  final OrderEntity order;
  final VoidCallback? onBackToHome;

  const OrderConfirmationScreen({
    super.key,
    required this.order,
    this.onBackToHome,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_outline,
                size: 100,
                color: AppColors.primaryColor,
              ),
              const SizedBox(height: 24),
              Text(
                'checkout.order_confirmed_title'.tr(context: context),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'checkout.order_confirmed_subtitle'.tr(context: context, args: [order.id]),
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.greyColor),
              ),
              const SizedBox(height: 32),
              AppButton(
                text: 'checkout.back_to_home'.tr(context: context),
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  onBackToHome?.call();
                },
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const OrdersScreen()),
                  );
                },
                child: Text('checkout.view_orders'.tr(context: context)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
