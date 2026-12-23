import 'package:flutter/material.dart';
import 'package:iti_final_project/core/helpers/app_text_styles.dart';

import 'app_colors.dart';

class AppFormField extends StatelessWidget {
   AppFormField({super.key,
     required this.hintText,
     required this.controller,
     this.validator,
     this.obscureText=false,
     this.suffixIcon,
     this.showSearchIcon=false
     });

  final String hintText;
  final TextEditingController controller;
  final String ?Function(String?)? validator;
  final bool obscureText;
  final Widget? suffixIcon;
  bool? showSearchIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,

      decoration: InputDecoration(
        prefixIcon: showSearchIcon==false?
        SizedBox.shrink():
        Icon(
            Icons.search,
            color: AppColors.lightGrey
        ),
          suffixIcon: suffixIcon,
          hintText: hintText,
          filled: true,
          fillColor: AppColors.whiteColor,
          hintStyle: AppTextStyles.kText14Grey,
          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: AppColors.greyColor),
          ),
        focusColor: AppColors.primaryColor
      ),
    );
  }
}


