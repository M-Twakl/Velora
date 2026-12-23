import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class SizeBox extends StatelessWidget {
  final String size;
  final bool isSelected;
  final VoidCallback onTap;

  const SizeBox({
    super.key,
    required this.size,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        margin: const EdgeInsetsDirectional.only(end: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor
              : (isDark ? AppColors.darkCard : AppColors.whiteColor),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryColor
                : (isDark ? AppColors.darkBorder : AppColors.greyShade400),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          size,
          style: TextStyle(
            color: isSelected
                ? AppColors.whiteColor
                : (isDark ? AppColors.whiteColor : AppColors.blackColor),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
