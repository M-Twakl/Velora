import '../../../../core/utils/result.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../entities/cart_entity.dart';

abstract class CartRepository {
  Future<Result<CartEntity>> getCart();
  Future<Result<CartEntity>> addToCart({
    required ProductEntity product,
    int quantity = 1,
    String? selectedSize,
  });
  Future<Result<CartEntity>> updateQuantity({
    required int productId,
    required int quantity,
    String? selectedSize,
  });
  Future<Result<CartEntity>> removeFromCart({
    required int productId,
    String? selectedSize,
  });
  Future<Result<CartEntity>> clearCart();
}
