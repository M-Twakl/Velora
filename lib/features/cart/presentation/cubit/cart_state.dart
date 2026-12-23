import 'package:equatable/equatable.dart';
import '../../domain/entities/cart_entity.dart';

sealed class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

final class CartInitial extends CartState {
  const CartInitial();
}

final class CartLoading extends CartState {
  const CartLoading();
}

final class CartLoaded extends CartState {
  final CartEntity cart;
  const CartLoaded(this.cart);

  @override
  List<Object?> get props => [cart];
}

final class CartFailure extends CartState {
  final String message;
  const CartFailure(this.message);

  @override
  List<Object?> get props => [message];
}
