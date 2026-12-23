import 'package:flutter_test/flutter_test.dart';
import 'package:iti_final_project/features/cart/domain/entities/cart_entity.dart';

void main() {
  group('CartEntity calculations', () {
    test('calculates subtotal, shipping fee, tax, and total below \$200', () {
      const cart = CartEntity(
        items: [
          CartItemEntity(
            productId: 1,
            title: 'Sneakers',
            price: 50.0,
            quantity: 2,
            thumbnail: '',
          ),
        ],
      );

      expect(cart.subtotal, 100.0);
      expect(cart.shippingFee, 15.0);
      expect(cart.estimatedTax, 5.0);
      expect(cart.total, 120.0);
      expect(cart.totalItemsCount, 2);
    });

    test('applies free shipping when subtotal is above \$200', () {
      const cart = CartEntity(
        items: [
          CartItemEntity(
            productId: 2,
            title: 'Jacket',
            price: 250.0,
            quantity: 1,
            thumbnail: '',
          ),
        ],
      );

      expect(cart.subtotal, 250.0);
      expect(cart.shippingFee, 0.0);
      expect(cart.estimatedTax, 12.5);
      expect(cart.total, 262.5);
    });

    test('returns zeros for empty cart', () {
      const cart = CartEntity();
      expect(cart.isEmpty, isTrue);
      expect(cart.subtotal, 0.0);
      expect(cart.shippingFee, 0.0);
      expect(cart.estimatedTax, 0.0);
      expect(cart.total, 0.0);
    });
  });
}
