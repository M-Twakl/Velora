import 'package:flutter/material.dart';
import 'package:iti_final_project/core/helpers/home_dot.dart';

final List<String> bannerImages = [
  'assets/images/banner1.png',
  'assets/images/banner2.png',
  'assets/images/banner3.png',
  'assets/images/banner4.png',
];

class AppBanner extends StatefulWidget {
  const AppBanner({super.key, this.isStatic = false});

  final bool isStatic;

  @override
  State<AppBanner> createState() => _AppBannerState();
}

class _AppBannerState extends State<AppBanner> {
  late final PageController pageController;
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isStatic) {
      return SizedBox(
        height: 130,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(bannerImages[0], fit: BoxFit.cover),
        ),
      );
    }
    return Column(
      children: [
        SizedBox(
          height: 130,
          width: double.infinity,
          child: PageView.builder(
            controller: pageController,
            itemCount: bannerImages.length,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(bannerImages[index], fit: BoxFit.cover),
              );
            },
          ),
        ),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            bannerImages.length,
            (index) => HomeDot(isActive: index == currentPage),
          ),
        ),
      ],
    );
  }
}
