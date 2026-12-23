import 'package:flutter/material.dart';

import '../../core/helpers/app_colors.dart';
import '../../core/helpers/price_row.dart';
import '../../models/cart_model.dart';

class CheckoutBar extends StatelessWidget {
  const CheckoutBar({super.key, required this.cart});

  final CartModel cart;

  @override
  Widget build(BuildContext context) {

    final double shippingFee = cart.total > 200 ? 0.0 : 15.0;
    final double tax = cart.total * 0.05;
    final double grandTotal = cart.total + shippingFee + tax;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            PriceRow(title: 'Subtotal',amount:  '\$ ${cart.total.toStringAsFixed(2)}'),
            const SizedBox(height: 10),
            PriceRow(title: 'Shipping Fee',amount:  shippingFee == 0 ? 'Free' : '\$ ${shippingFee.toStringAsFixed(2)}'),
            const SizedBox(height: 10),
            PriceRow(title: 'Estimated Tax', amount: '\$ ${tax.toStringAsFixed(2)}'),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Divider(color: Colors.white30, height: 1),
            ),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                Text('\$ ${grandTotal.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 25),


            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.whiteColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {

                },
                child: Text('Proceed to Checkout', style: TextStyle(color: AppColors.primaryColor, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
