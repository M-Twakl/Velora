import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_final_project/features/home_nav/screens/cart/cart_cubit.dart';
import 'package:iti_final_project/features/widgets/empty_cart_view.dart';

import '../../../../core/helpers/app_colors.dart';
import '../../../../core/helpers/cart_item.dart';
import '../../../widgets/checkout_bar_view.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      CartCubit()
        ..getCart(),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
          title: const Text('My Cart', style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {

            if (state is CartLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is CartFailure) {
              return EmptyCart();
            }

            if (state is CartSuccess) {
              final cart = state.cartModel;

              if (cart.products.isEmpty) {
                return EmptyCart();
              }

              return Column(
                children: [

                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(20),
                      itemCount: cart.products.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 15),
                      itemBuilder: (context, index) {
                        return CartItem(product: cart.products[index]);
                      },
                    ),
                  ),


                  CheckoutBar(cart: cart),
                ],
              );
            }
            return SizedBox();



          },
        ),
      ),
    );
  }
}
