import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'app_form_field.dart';

class AppPasswordField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;

  const AppPasswordField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
    this.textInputAction,
  });

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      hintText: widget.hintText,
      controller: widget.controller,
      validator: widget.validator,
      textInputAction: widget.textInputAction,
      obscureText: _obscureText,
      suffixIcon: IconButton(
        onPressed: () => setState(() => _obscureText = !_obscureText),
        icon: Icon(
          _obscureText ? Icons.visibility_off : Icons.visibility,
          color: AppColors.greyColor,
        ),
      ),
    );
  }
}
