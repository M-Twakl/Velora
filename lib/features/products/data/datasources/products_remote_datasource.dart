import '../../../../core/network/dio_client.dart';
import '../models/product_dto.dart';

abstract class ProductsRemoteDataSource {
  Future<List<ProductDto>> getAllProducts();
  Future<List<CategoryDto>> getCategories();
  Future<List<ProductDto>> searchProducts(String query);
  Future<List<ProductDto>> getProductsByCategory(String slug);
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final DioClient _client;

  ProductsRemoteDataSourceImpl(this._client);

  List<ProductDto> _parseProducts(dynamic data) {
    final list = (data as Map<String, dynamic>?)?['products'] as List? ?? [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(ProductDto.fromJson)
        .toList();
  }

  @override
  Future<List<ProductDto>> getAllProducts() async {
    final response = await _client.get('products');
    return _parseProducts(response.data);
  }

  @override
  Future<List<CategoryDto>> getCategories() async {
    final response = await _client.get('products/categories');
    final list = response.data as List? ?? [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(CategoryDto.fromJson)
        .toList();
  }

  @override
  Future<List<ProductDto>> searchProducts(String query) async {
    final response = await _client.get(
      'products/search',
      queryParameters: {'q': query},
    );
    return _parseProducts(response.data);
  }

  @override
  Future<List<ProductDto>> getProductsByCategory(String slug) async {
    final encodedSlug = Uri.encodeComponent(slug);
    final response = await _client.get('products/category/$encodedSlug');
    return _parseProducts(response.data);
  }
}
