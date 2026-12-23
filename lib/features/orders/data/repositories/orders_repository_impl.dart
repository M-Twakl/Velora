import 'package:easy_localization/easy_localization.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../cart/domain/entities/cart_entity.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/orders_repository.dart';
import '../datasources/orders_remote_datasource.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource _remote;

  OrdersRepositoryImpl(this._remote);

  @override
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
  }) async {
    try {
      final order = await _remote.placeOrder(
        items: items,
        subtotal: subtotal,
        shippingFee: shippingFee,
        tax: tax,
        total: total,
        fullName: fullName,
        phone: phone,
        city: city,
        streetAddress: streetAddress,
        notes: notes,
      );
      return Success(order);
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<List<OrderEntity>>> getOrders() async {
    try {
      return Success(await _remote.getOrders());
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }
}
