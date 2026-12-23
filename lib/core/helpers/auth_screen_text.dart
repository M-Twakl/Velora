import 'package:flutter/material.dart';

import 'app_text_styles.dart';

class AuthScreenText extends StatelessWidget {
  const AuthScreenText({
    super.key, required this.text,
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
        text,
        style: AppTextStyles.kText16Black,
        textAlign: TextAlign.left
    );
  }
}