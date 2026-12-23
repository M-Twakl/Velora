import 'package:easy_localization/easy_localization.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../domain/entities/cart_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_remote_datasource.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource _remote;

  CartRepositoryImpl(this._remote);

  Future<Result<CartEntity>> _run(Future<CartEntity> Function() action) async {
    try {
      return Success(await action());
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<CartEntity>> getCart() => _run(_remote.getCart);

  @override
  Future<Result<CartEntity>> addToCart({
    required ProductEntity product,
    int quantity = 1,
    String? selectedSize,
  }) {
    return _run(
      () => _remote.addToCart(
        product: product,
        quantity: quantity,
        selectedSize: selectedSize,
      ),
    );
  }

  @override
  Future<Result<CartEntity>> updateQuantity({
    required int productId,
    required int quantity,
    String? selectedSize,
  }) {
    return _run(
      () => _remote.updateQuantity(
        productId: productId,
        quantity: quantity,
        selectedSize: selectedSize,
      ),
    );
  }

  @override
  Future<Result<CartEntity>> removeFromCart({
    required int productId,
    String? selectedSize,
  }) {
    return _run(
      () => _remote.removeFromCart(
        productId: productId,
        selectedSize: selectedSize,
      ),
    );
  }

  @override
  Future<Result<CartEntity>> clearCart() => _run(_remote.clearCart);
}
