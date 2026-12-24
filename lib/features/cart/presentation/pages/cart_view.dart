import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../orders/presentation/pages/checkout_view.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';
import '../widgets/cart_item.dart';
import '../widgets/checkout_bar_view.dart';
import '../widgets/empty_cart_view.dart';

class CartScreen extends StatelessWidget {
  final VoidCallback onContinueShopping;

  const CartScreen({super.key, required this.onContinueShopping});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('cart.my_cart'.tr(context: context)),
        actions: [
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              if (state is CartLoaded && !state.cart.isEmpty) {
                return IconButton(
                  tooltip: 'cart.clear_cart'.tr(context: context),
                  onPressed: () => context.read<CartCubit>().clearCart(),
                  icon: const Icon(Icons.delete_sweep_outlined),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading || state is CartInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CartFailure) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.message, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => context.read<CartCubit>().getCart(),
                      child: Text('common.retry'.tr(context: context)),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is CartLoaded) {
            if (state.cart.isEmpty) {
              return EmptyCart(onContinueShopping: onContinueShopping);
            }
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 16),
                    itemCount: state.cart.items.length,
                    itemBuilder: (_, index) =>
                        CartItem(item: state.cart.items[index]),
                  ),
                ),
                CheckoutBar(
                  cart: state.cart,
                  onCheckout: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CheckoutScreen(
                          items: state.cart.items,
                          subtotal: state.cart.subtotal,
                          shippingFee: state.cart.shippingFee,
                          tax: state.cart.estimatedTax,
                          total: state.cart.total,
                          clearCartOnOrder: true,
                          onBackToHome: onContinueShopping,
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
