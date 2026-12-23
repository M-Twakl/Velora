import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cart/domain/entities/cart_entity.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repositories/orders_repository.dart';

sealed class OrdersState extends Equatable {
  const OrdersState();
  @override
  List<Object?> get props => [];
}

final class OrdersInitial extends OrdersState {
  const OrdersInitial();
}

final class OrdersLoading extends OrdersState {
  const OrdersLoading();
}

final class OrdersLoaded extends OrdersState {
  final List<OrderEntity> orders;
  const OrdersLoaded(this.orders);
  @override
  List<Object?> get props => [orders];
}

final class OrderPlaced extends OrdersState {
  final OrderEntity order;
  const OrderPlaced(this.order);
  @override
  List<Object?> get props => [order];
}

final class OrdersError extends OrdersState {
  final String message;
  const OrdersError(this.message);
  @override
  List<Object?> get props => [message];
}

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepository _repository;

  OrdersCubit(this._repository) : super(const OrdersInitial());

  Future<void> getOrders() async {
    emit(const OrdersLoading());
    final res = await _repository.getOrders();
    res.fold(
      onFailure: (f) => emit(OrdersError(f.message)),
      onSuccess: (orders) => emit(OrdersLoaded(orders)),
    );
  }

  Future<void> placeOrder({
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
    emit(const OrdersLoading());
    final res = await _repository.placeOrder(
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
    res.fold(
      onFailure: (f) => emit(OrdersError(f.message)),
      onSuccess: (order) => emit(OrderPlaced(order)),
    );
  }
}
