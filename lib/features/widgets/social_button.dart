import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iti_final_project/core/helpers/app_colors.dart';

class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({super.key,
    required this.icon,

    required this.onTap});

  final String icon;
  final VoidCallback onTap;


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.lightGrey),
          color: AppColors.whiteColor
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            height: 30,
            width: 30,
          ),
        ),
      ),
    );
  }
}
