import 'package:easy_localization/easy_localization.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../domain/entities/wishlist_item_entity.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../datasources/wishlist_remote_datasource.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  final WishlistRemoteDataSource _remote;

  WishlistRepositoryImpl(this._remote);

  @override
  Future<Result<List<WishlistItemEntity>>> getWishlist() async {
    try {
      return Success(await _remote.getWishlist());
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<List<WishlistItemEntity>>> toggleWishlist(
    ProductEntity product,
  ) async {
    try {
      return Success(await _remote.toggleWishlist(product));
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }
}
