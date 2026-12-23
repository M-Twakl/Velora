import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {

  static const kText14White =TextStyle(
      color: AppColors.whiteColor,
      fontSize: 14,
      fontWeight: FontWeight.w600
  );

  static const kText12Black = TextStyle(fontSize: 12, color: AppColors.blackColor,fontWeight: FontWeight.w400);

  static final kText14Grey = TextStyle(
      fontSize: 14,
      color: AppColors.greyShade400,
      fontWeight: FontWeight.w400
  );

  static const kText15Black = TextStyle(fontSize: 15, fontWeight: FontWeight.bold, decoration: TextDecoration.underline,);
  static const kText15Grey = TextStyle(fontSize: 15,color: AppColors.greyColor, fontWeight: FontWeight.w400);
  static const kText20Black = TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.blackColor);
  static const kText14Primary = TextStyle(color: AppColors.primaryColor, fontSize: 14, fontWeight: FontWeight.w600);


  static const kText34Black = TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.bold,
      color: AppColors.blackColor
  );
  static const kText26White = TextStyle(
      color: AppColors.whiteColor,
      fontSize: 26,
      fontWeight: FontWeight.bold
  );
  static const kText16Black = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColors.blackColor
  );
  static const kText18Black = TextStyle(fontWeight: FontWeight.bold, fontSize: 18,color: AppColors.blackColor);
  static const kText18Grey = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: AppColors.greyColor,
      height: 1.5
  );
  static const kText16White = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Colors.white
  );


}