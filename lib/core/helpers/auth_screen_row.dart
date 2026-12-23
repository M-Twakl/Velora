import 'app_text_styles.dart';
import 'package:flutter/material.dart';

class AuthScreenRow extends StatelessWidget {
  const AuthScreenRow({
    super.key, required this.text, required this.textButton, required this.routeScreen,
  });

  final String text;
  final String textButton;
  final Widget routeScreen;


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: AppTextStyles.kText15Grey,
        ),
        TextButton(
            onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                    builder: (context) => routeScreen
                )
            ),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              minimumSize: Size.zero,
            ),
            child: Text(
                textButton,
                style: AppTextStyles.kText15Black
            )
        )
      ],
    );
  }
}