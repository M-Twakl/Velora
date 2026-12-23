import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_final_project/core/network/app_end_points.dart';
import 'package:iti_final_project/core/network/dio_helper.dart';
import '../../../models/all_products_model.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(ProductsInitial());


  Future<void> getAllProducts() async {
    try {
      emit(ProductsLoading());
      final Response response = await DioHelper.dio!.get(
          AppEndPoints.allProducts
      );


      final productsResponse  = ProductsResponse.fromJson(response.data);

      emit(ProductsSuccess(productsResponse.products));
    } on DioException catch (e) {
      emit(ProductsFailure(e.message ?? "No Products"));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }

}




