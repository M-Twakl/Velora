import 'package:flutter/material.dart';
import 'package:iti_final_project/features/home_nav/screens/cart/cart_view.dart';
import 'package:iti_final_project/features/home_nav/screens/home/home_view.dart';
import 'package:iti_final_project/features/home_nav/screens/profile/profile_view.dart';
import 'package:iti_final_project/features/home_nav/screens/search_view.dart';

import '../../core/helpers/app_colors.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {

  int currentIndex= 0;
  List<Widget>screens =[
    HomeScreen(),
    SearchScreen(),
    CartScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: BottomNavigationBar(

            currentIndex: currentIndex,
            onTap: (value){
              setState(() {
                currentIndex=value;
              });
            },
            type: BottomNavigationBarType.fixed,
            selectedFontSize: 16,
            unselectedFontSize: 12,
            selectedItemColor: AppColors.primaryColor,
            unselectedItemColor: AppColors.lightGrey,
            elevation: 0,
            backgroundColor: Colors.transparent,

            items: [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined,size: 24),
                  label: "Home"
              ),BottomNavigationBarItem(
                  icon: Icon(Icons.search,size: 24),
                  label: "Search"
              ),
              BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart_outlined,size: 24),
                  label: "Cart"
              ),
              BottomNavigationBarItem(
                  icon: Icon(Icons.account_circle_outlined,size: 24),
                  label: "Account"
              ),
            ]
        ),
      ),
      body: screens[currentIndex],
    );
  }
}
