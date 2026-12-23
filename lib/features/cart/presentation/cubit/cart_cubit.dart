import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../domain/entities/cart_entity.dart';
import '../../domain/usecases/cart_usecases.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartUseCase _getCart;
  final AddToCartUseCase _addToCart;
  final UpdateCartQuantityUseCase _updateQuantity;
  final RemoveFromCartUseCase _removeFromCart;
  final ClearCartUseCase _clearCart;

  CartCubit({
    required GetCartUseCase getCart,
    required AddToCartUseCase addToCart,
    required UpdateCartQuantityUseCase updateQuantity,
    required RemoveFromCartUseCase removeFromCart,
    required ClearCartUseCase clearCart,
  }) : _getCart = getCart,
       _addToCart = addToCart,
       _updateQuantity = updateQuantity,
       _removeFromCart = removeFromCart,
       _clearCart = clearCart,
       super(const CartInitial());

  Future<void> getCart() async {
    emit(const CartLoading());
    final result = await _getCart();
    result.fold(
      onFailure: (f) => emit(CartFailure(f.message)),
      onSuccess: (cart) => emit(CartLoaded(cart)),
    );
  }

  Future<bool> addToCart({
    required ProductEntity product,
    int quantity = 1,
    String? selectedSize,
  }) async {
    final result = await _addToCart(
      product: product,
      quantity: quantity,
      selectedSize: selectedSize,
    );
    return result.fold(
      onFailure: (f) {
        emit(CartFailure(f.message));
        return false;
      },
      onSuccess: (cart) {
        emit(CartLoaded(cart));
        return true;
      },
    );
  }

  Future<void> updateQuantity({
    required int productId,
    required int quantity,
    String? selectedSize,
  }) async {
    final result = await _updateQuantity(
      productId: productId,
      quantity: quantity,
      selectedSize: selectedSize,
    );
    result.fold(
      onFailure: (f) => emit(CartFailure(f.message)),
      onSuccess: (cart) => emit(CartLoaded(cart)),
    );
  }

  Future<void> removeFromCart({
    required int productId,
    String? selectedSize,
  }) async {
    final result = await _removeFromCart(
      productId: productId,
      selectedSize: selectedSize,
    );
    result.fold(
      onFailure: (f) => emit(CartFailure(f.message)),
      onSuccess: (cart) => emit(CartLoaded(cart)),
    );
  }

  Future<void> clearCart() async {
    final result = await _clearCart();
    result.fold(
      onFailure: (f) => emit(CartFailure(f.message)),
      onSuccess: (cart) => emit(CartLoaded(cart)),
    );
  }

  void setEmptyLocally() {
    emit(const CartLoaded(CartEntity(items: [])));
  }
}
