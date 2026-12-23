import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HomeDot extends StatelessWidget {
  final bool isActive;

  const HomeDot({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 16 : 8,
      height: 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: isActive ? AppColors.primaryColor : AppColors.greyShade400,
      ),
    );
  }
}
