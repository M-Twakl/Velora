import '../../../../core/utils/result.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../entities/cart_entity.dart';
import '../repositories/cart_repository.dart';

class GetCartUseCase {
  final CartRepository _repository;
  GetCartUseCase(this._repository);

  Future<Result<CartEntity>> call() => _repository.getCart();
}

class AddToCartUseCase {
  final CartRepository _repository;
  AddToCartUseCase(this._repository);

  Future<Result<CartEntity>> call({
    required ProductEntity product,
    int quantity = 1,
    String? selectedSize,
  }) {
    return _repository.addToCart(
      product: product,
      quantity: quantity,
      selectedSize: selectedSize,
    );
  }
}

class UpdateCartQuantityUseCase {
  final CartRepository _repository;
  UpdateCartQuantityUseCase(this._repository);

  Future<Result<CartEntity>> call({
    required int productId,
    required int quantity,
    String? selectedSize,
  }) {
    return _repository.updateQuantity(
      productId: productId,
      quantity: quantity,
      selectedSize: selectedSize,
    );
  }
}

class RemoveFromCartUseCase {
  final CartRepository _repository;
  RemoveFromCartUseCase(this._repository);

  Future<Result<CartEntity>> call({
    required int productId,
    String? selectedSize,
  }) {
    return _repository.removeFromCart(
      productId: productId,
      selectedSize: selectedSize,
    );
  }
}

class ClearCartUseCase {
  final CartRepository _repository;
  ClearCartUseCase(this._repository);

  Future<Result<CartEntity>> call() => _repository.clearCart();
}
