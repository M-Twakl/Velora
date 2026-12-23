import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/app_end_points.dart';
import '../../../../core/network/dio_helper.dart';
import '../../../../models/cart_model.dart';
part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  Future<void> getCart() async {
    try {
      emit(CartLoading());

      final response = await DioHelper.dio!.get(AppEndPoints.getCart);

      if (response.data['carts'] != null && response.data['carts'].isNotEmpty) {
        final cartModel = CartModel.fromJson(response.data['carts'][0]);
        emit(CartSuccess(cartModel));
      } else {
        emit(CartFailure('Shopping cart is empty'));
      }
    } on DioException catch (e) {
      emit(CartFailure(e.message ?? "Error found"));
    } catch (e) {
      emit(CartFailure(e.toString()));
    }
  }

  Future<void> addToCart(int productId, {int quantity = 1}) async {
    try {
      emit(CartLoading());
      final response = await DioHelper.dio!.post(
        AppEndPoints.addToCart,
        data: {
          "userId": 5,
          "products": [
            {"id": productId, "quantity": quantity},
          ],
        },
      );

      final updatedCart = CartModel.fromJson(response.data);
      emit(CartSuccess(updatedCart));
    } on DioException catch (e) {
      emit(CartFailure(e.message ?? "Error found"));
    } catch (e) {
      emit(CartFailure(e.toString()));
    }
  }

  Future<void> updateQuantity(int productId, int newQuantity) async {
    try {
      emit(CartLoading());
      final response = await DioHelper.dio!.put(
        AppEndPoints.updateCart,
        data: {
          "merge": true,
          "products": [
            {"id": productId, "quantity": newQuantity},
          ],
        },
      );
      final updatedCart = CartModel.fromJson(response.data);
      emit(CartSuccess(updatedCart));
    } on DioException catch (e) {
      emit(CartFailure(e.message ?? "Error found"));
    } catch (e) {
      emit(CartFailure(e.toString()));
    }
  }
}
