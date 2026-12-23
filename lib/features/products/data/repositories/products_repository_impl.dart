import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/products_repository.dart';
import '../datasources/products_remote_datasource.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource _remote;

  ProductsRepositoryImpl(this._remote);

  Future<Result<T>> _run<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.connectionError) {
        return Error(NetworkFailure('common.network_error'.tr()));
      }
      return Error(ServerFailure('common.error_generic'.tr()));
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<List<ProductEntity>>> getAllProducts() =>
      _run(_remote.getAllProducts);

  @override
  Future<Result<List<CategoryEntity>>> getCategories() =>
      _run(_remote.getCategories);

  @override
  Future<Result<List<ProductEntity>>> searchProducts(String query) =>
      _run(() => _remote.searchProducts(query));

  @override
  Future<Result<List<ProductEntity>>> getProductsByCategory(String slug) =>
      _run(() => _remote.getProductsByCategory(slug));
}
