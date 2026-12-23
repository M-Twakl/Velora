import 'package:easy_localization/easy_localization.dart';

class AppValidators {
  AppValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9.!#$%&*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)+$',
  );

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'validation.email_required'.tr();
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'validation.email_invalid'.tr();
    }
    return null;
  }

  static String? validatePassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'validation.password_required'.tr();
    }
    if (text.length < 8) {
      return 'validation.password_min_length'.tr();
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'validation.confirm_password_required'.tr();
    }
    if (text != password) {
      return 'validation.passwords_do_not_match'.tr();
    }
    return null;
  }

  static String? validateRequired(String? value, {String? fieldKey}) {
    if (value == null || value.trim().isEmpty) {
      return fieldKey?.tr() ?? 'validation.field_required'.tr();
    }
    return null;
  }

  static String? validatePhone(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'validation.phone_required'.tr();
    }
    if (!RegExp(r'^\+?[0-9]{8,15}$').hasMatch(trimmed)) {
      return 'validation.phone_invalid'.tr();
    }
    return null;
  }
}
