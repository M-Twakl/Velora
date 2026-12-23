import '../../../../core/utils/result.dart';
import '../entities/product_entity.dart';
import '../repositories/products_repository.dart';

class GetAllProductsUseCase {
  final ProductsRepository _repository;
  GetAllProductsUseCase(this._repository);

  Future<Result<List<ProductEntity>>> call() => _repository.getAllProducts();
}

class GetCategoriesUseCase {
  final ProductsRepository _repository;
  GetCategoriesUseCase(this._repository);

  Future<Result<List<CategoryEntity>>> call() => _repository.getCategories();
}

class SearchProductsUseCase {
  final ProductsRepository _repository;
  SearchProductsUseCase(this._repository);

  Future<Result<List<ProductEntity>>> call(String query) =>
      _repository.searchProducts(query.trim());
}

class GetProductsByCategoryUseCase {
  final ProductsRepository _repository;
  GetProductsByCategoryUseCase(this._repository);

  Future<Result<List<ProductEntity>>> call(String slug) =>
      _repository.getProductsByCategory(slug);
}
