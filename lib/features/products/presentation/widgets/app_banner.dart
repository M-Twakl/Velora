import 'package:flutter/material.dart';
import '../../../../core/widgets/home_dot.dart';

class AppBanner extends StatefulWidget {
  final bool showDots;

  const AppBanner({super.key, this.showDots = true});

  @override
  State<AppBanner> createState() => _AppBannerState();
}

class _AppBannerState extends State<AppBanner> {
  static const List<String> _bannerImages = [
    'assets/images/banner1.png',
    'assets/images/banner2.png',
    'assets/images/banner3.png',
    'assets/images/banner4.png',
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (!widget.showDots) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(
            _bannerImages.first,
            height: 140,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 140,
          child: PageView.builder(
            itemCount: _bannerImages.length,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (_, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    _bannerImages[index],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _bannerImages.length,
            (index) => HomeDot(isActive: _currentIndex == index),
          ),
        ),
      ],
    );
  }
}
