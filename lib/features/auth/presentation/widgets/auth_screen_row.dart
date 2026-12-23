import 'package:flutter/material.dart';
import '../../../../core/theme/app_text_styles.dart';

class AuthScreenRow extends StatelessWidget {
  final String text1;
  final String text2;
  final VoidCallback onTap;

  const AuthScreenRow({
    super.key,
    required this.text1,
    required this.text2,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text1, style: AppTextStyles.kText15Grey),
        TextButton(
          onPressed: onTap,
          child: Text(text2, style: AppTextStyles.kText14Primary),
        ),
      ],
    );
  }
}
