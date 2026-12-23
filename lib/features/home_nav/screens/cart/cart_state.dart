part of 'cart_cubit.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}
final class CartLoading extends CartState {}
final class CartSuccess extends CartState {
  final CartModel cartModel;
  CartSuccess(this.cartModel);
}

final class CartFailure extends CartState {
  final String msg;
  CartFailure(this.msg);
}