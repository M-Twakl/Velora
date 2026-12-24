import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../products/presentation/pages/details_view.dart';
import '../../../products/presentation/widgets/product_item.dart';
import '../cubit/wishlist_cubit.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('wishlist.title'.tr(context: context))),
      body: BlocBuilder<WishlistCubit, WishlistState>(
        builder: (context, state) {
          if (state is WishlistLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is WishlistError) {
            return Center(child: Text(state.message));
          }
          if (state is WishlistLoaded) {
            if (state.items.isEmpty) {
              return Center(child: Text('wishlist.empty'.tr(context: context)));
            }
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final product = state.items[index].toProductEntity();
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => DetailsScreen(product: product),
                      ),
                    );
                  },
                  child: ProductItem(product: product, showPlus: true),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
