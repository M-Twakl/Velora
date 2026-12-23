import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_final_project/core/helpers/category_row.dart';
import 'package:iti_final_project/core/helpers/product_item.dart';
import 'package:iti_final_project/features/home_nav/products/products_cubit.dart';
import '../../../../core/helpers/app_colors.dart';
import '../../../../models/all_products_model.dart';
import '../../../widgets/HOME_HEADER.dart';
import 'ai_chat_screen.dart';
import 'details/details_view.dart';
part 'package:iti_final_project/features/widgets/all_products.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductsCubit()..getAllProducts(),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.whiteColor,
          floatingActionButton: FloatingActionButton(
              onPressed: (){
                Navigator.of(context).push(
                  MaterialPageRoute(
                  builder: (context) =>  AiChatScreen(),
                ),
                );
              },
            backgroundColor: AppColors.primaryColor,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.support_agent, color: Colors.white, size: 28),
          ),
          body: BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) {
              if (state is ProductsLoading){
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (state is ProductsFailure){
                return Center(child: Text(state.msg));
              }
              if (state is ProductsSuccess) {

                final allProducts = state.products;
                final featuredList = allProducts.take(allProducts.length ~/ 2).toList();
                final popularList = allProducts.skip(allProducts.length ~/ 2).toList();

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeHeader(),
                      SizedBox(height: 20),
                      CategoryRow(title: 'Featured', products: featuredList),
                      SizedBox(height: 10),
                      AllProducts(products: featuredList),
                      SizedBox(height: 20,),
                      CategoryRow(title: 'Most Popular', products: popularList),
                      SizedBox(height: 10,),
                      AllProducts(products: popularList)
                    ],
                  ),
                );
              }
              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}