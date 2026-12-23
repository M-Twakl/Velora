import '../../../../core/utils/result.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../entities/wishlist_item_entity.dart';

abstract class WishlistRepository {
  Future<Result<List<WishlistItemEntity>>> getWishlist();
  Future<Result<List<WishlistItemEntity>>> toggleWishlist(ProductEntity product);
}
