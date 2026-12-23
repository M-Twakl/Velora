import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppFormField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool obscureText;
  final bool showSearchIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onChanged;
  final bool enabled;

  const AppFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText = false,
    this.showSearchIcon = false,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onChanged: onChanged,
      enabled: enabled,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: AppColors.greyColor),
        prefixIcon: showSearchIcon
            ? const Icon(Icons.search, color: AppColors.greyColor)
            : prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
