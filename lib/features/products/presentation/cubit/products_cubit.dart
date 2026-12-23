import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/products_usecases.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetAllProductsUseCase _getAllProducts;

  ProductsCubit(this._getAllProducts) : super(const ProductsInitial());

  Future<void> getAllProducts() async {
    emit(const ProductsLoading());
    final result = await _getAllProducts();
    result.fold(
      onFailure: (f) => emit(ProductsFailure(f.message)),
      onSuccess: (products) => emit(ProductsSuccess(products)),
    );
  }
}
