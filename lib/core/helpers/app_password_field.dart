import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_form_field.dart';

class AppPasswordField extends StatefulWidget {
  const AppPasswordField({super.key, required this.controller, required this.hintText});

  final TextEditingController controller;
  final String hintText;

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    return AppFormField(
      hintText: widget.hintText,
      controller: widget.controller,
      obscureText: obscureText,
      suffixIcon: IconButton(
          onPressed: (){
            setState(() {
              obscureText = !obscureText;
            });
          },
          icon: Icon(
            obscureText ? Icons.visibility_off : Icons.visibility,
            color: AppColors.primaryColor,
          )
      )

    );
  }
}
