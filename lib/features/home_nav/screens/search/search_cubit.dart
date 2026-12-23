import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_final_project/core/network/app_end_points.dart';
import 'package:iti_final_project/core/network/dio_helper.dart';
import '../../../../models/all_products_model.dart';

part 'search_state.dart';



class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  List<dynamic> categoriesList = [];

  Future<void> getCategories() async {
    try{

      final response = await DioHelper.dio!.get(AppEndPoints.categories);
      categoriesList = response.data;
      emit(SearchInitial());

    }on DioException catch(e) {
      emit(SearchFailure(e.message ?? "Error fetching categories"));
    } catch(e){
      emit(SearchFailure(e.toString()));
    }
  }

  Future<void> searchProducts(String value) async {
    try {
      emit(SearchLoading());

      final Response response = await DioHelper.dio!.get(
        AppEndPoints.search,
        queryParameters: {'q' : value}
      );

      final productsResponse = ProductsResponse.fromJson(response.data);
      final List<Product> data = productsResponse.products;

      emit(SearchSuccess(data));

    } on DioException catch(e) {
      emit(SearchFailure(e.message ?? 'error found'));
    } catch(e) {
      emit(SearchFailure(e.toString()));
    }
  }

  Future<void> searchByCategory(String categorySlug) async {
    try{
      emit(SearchLoading());

      final response = await DioHelper.dio!.get(
        '${AppEndPoints.productsByCategory}$categorySlug',
      );
      final productsResponse = ProductsResponse.fromJson(response.data);
      final List<Product> data = productsResponse.products;

      emit(SearchSuccess(data));
    } on DioException catch(e) {
      emit(SearchFailure(e.message ?? 'error found'));
    } catch(e) {
      emit(SearchFailure(e.toString()));
    }
  }

}
