import '../../../../core/utils/result.dart';
import '../../../cart/domain/entities/cart_entity.dart';
import '../entities/order_entity.dart';

abstract class OrdersRepository {
  Future<Result<OrderEntity>> placeOrder({
    required List<CartItemEntity> items,
    required double subtotal,
    required double shippingFee,
    required double tax,
    required double total,
    required String fullName,
    required String phone,
    required String city,
    required String streetAddress,
    String notes = '',
  });

  Future<Result<List<OrderEntity>>> getOrders();
}
