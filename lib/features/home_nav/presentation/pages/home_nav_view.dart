import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../cart/presentation/cubit/cart_state.dart';
import '../../../cart/presentation/pages/cart_view.dart';
import '../../../products/presentation/cubit/products_cubit.dart';
import '../../../products/presentation/cubit/search_cubit.dart';
import '../../../products/presentation/pages/home_view.dart';
import '../../../products/presentation/pages/search_view.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../../../profile/presentation/pages/profile_view.dart';
import '../../../wishlist/presentation/cubit/wishlist_cubit.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<CartCubit>().getCart();
    context.read<WishlistCubit>().getWishlist();
    context.read<ProfileCubit>().loadProfile();
  }

  void _switchTab(int index) {
    if (mounted) {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<ProductsCubit>()..getAllProducts()),
        BlocProvider(create: (_) => sl<SearchCubit>()),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            HomeScreen(onSearchTap: () => _switchTab(1)),
            const SearchScreen(),
            CartScreen(onContinueShopping: () => _switchTab(0)),
            const ProfileScreen(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _switchTab,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home),
              label: 'nav.home'.tr(context: context),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.search),
              label: 'nav.search'.tr(context: context),
            ),
            BottomNavigationBarItem(
              icon: BlocBuilder<CartCubit, CartState>(
                builder: (_, state) {
                  final count = state is CartLoaded
                      ? state.cart.totalItemsCount
                      : 0;
                  return Badge(
                    isLabelVisible: count > 0,
                    label: Text('$count'),
                    child: const Icon(Icons.shopping_bag_outlined),
                  );
                },
              ),
              activeIcon: const Icon(Icons.shopping_bag),
              label: 'nav.cart'.tr(context: context),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline),
              activeIcon: const Icon(Icons.person),
              label: 'nav.account'.tr(context: context),
            ),
          ],
        ),
      ),
    );
  }
}
