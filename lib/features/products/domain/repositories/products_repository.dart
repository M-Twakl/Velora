import '../../../../core/utils/result.dart';
import '../entities/product_entity.dart';

abstract class ProductsRepository {
  Future<Result<List<ProductEntity>>> getAllProducts();
  Future<Result<List<CategoryEntity>>> getCategories();
  Future<Result<List<ProductEntity>>> searchProducts(String query);
  Future<Result<List<ProductEntity>>> getProductsByCategory(String slug);
}
