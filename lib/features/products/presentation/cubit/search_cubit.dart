import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/products_usecases.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final GetCategoriesUseCase _getCategories;
  final SearchProductsUseCase _searchProducts;
  final GetProductsByCategoryUseCase _getByCategory;

  List<CategoryEntity> categories = const [];
  String? selectedCategorySlug;

  SearchCubit({
    required GetCategoriesUseCase getCategories,
    required SearchProductsUseCase searchProducts,
    required GetProductsByCategoryUseCase getByCategory,
  }) : _getCategories = getCategories,
       _searchProducts = searchProducts,
       _getByCategory = getByCategory,
       super(const SearchInitial());

  Future<void> getCategories() async {
    final result = await _getCategories();
    result.fold(
      onFailure: (_) {},
      onSuccess: (data) {
        categories = data;
        if (state is SearchInitial) {
          emit(const SearchInitial());
        }
      },
    );
  }

  Future<void> searchProducts(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      selectedCategorySlug = null;
      emit(const SearchInitial());
      return;
    }
    selectedCategorySlug = null;
    emit(const SearchLoading());
    final result = await _searchProducts(trimmed);
    result.fold(
      onFailure: (f) => emit(SearchFailure(f.message)),
      onSuccess: (products) => emit(SearchSuccess(products)),
    );
  }

  Future<void> searchByCategory(String slug) async {
    selectedCategorySlug = slug;
    emit(const SearchLoading());
    final result = await _getByCategory(slug);
    result.fold(
      onFailure: (f) => emit(SearchFailure(f.message)),
      onSuccess: (products) => emit(SearchSuccess(products)),
    );
  }

  void clearSearch() {
    selectedCategorySlug = null;
    emit(const SearchInitial());
  }
}
