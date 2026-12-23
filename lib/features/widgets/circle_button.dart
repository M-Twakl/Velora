import 'package:flutter/material.dart';

import '../../core/helpers/app_colors.dart';

class CircleButton extends StatelessWidget {
  const CircleButton({super.key, required this.icon,this.iconColor=AppColors.blackColor, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.85),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
    );
  }
}
