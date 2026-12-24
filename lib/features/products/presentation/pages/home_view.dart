import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../ai_chat/presentation/pages/ai_chat_screen.dart';
import '../cubit/products_cubit.dart';
import '../cubit/products_state.dart';
import '../widgets/all_products.dart';
import '../widgets/app_banner.dart';
import '../widgets/category_row.dart';
import '../widgets/home_header.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onSearchTap;

  const HomeScreen({super.key, required this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.whiteColor,
        tooltip: 'ai_chat.title'.tr(context: context),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AiChatScreen()),
          );
        },
        child: const Icon(Icons.support_agent),
      ),
      body: SafeArea(
        child: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoading || state is ProductsInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProductsFailure) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.message, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<ProductsCubit>().getAllProducts(),
                        child: Text('common.retry'.tr(context: context)),
                      ),
                    ],
                  ),
                ),
              );
            }
            if (state is ProductsSuccess) {
              final allProducts = state.products;
              if (allProducts.isEmpty) {
                return Center(child: Text('home.no_products'.tr(context: context)));
              }
              final half = allProducts.length ~/ 2;
              final featured = allProducts.take(half).toList();
              final popular = allProducts.skip(half).toList();

              return RefreshIndicator(
                onRefresh: () => context.read<ProductsCubit>().getAllProducts(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeHeader(onSearchTap: onSearchTap),
                      const SizedBox(height: 16),
                      const AppBanner(),
                      const SizedBox(height: 16),
                      CategoryRow(
                        title: 'home.featured'.tr(context: context),
                        products: featured,
                      ),
                      const SizedBox(height: 8),
                      AllProducts(products: featured),
                      const SizedBox(height: 16),
                      CategoryRow(
                        title: 'home.most_popular'.tr(context: context),
                        products: popular,
                      ),
                      const SizedBox(height: 8),
                      AllProducts(products: popular),
                      const SizedBox(height: 70),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
