import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_password_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showChangePasswordDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => BlocProvider.value(
        value: context.read<AuthCubit>(),
        child: const _ChangePasswordDialog(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.locale.languageCode;

    return Scaffold(
      appBar: AppBar(title: Text('settings.title'.tr(context: context))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'settings.appearance'.tr(context: context),
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: AppColors.greyColor),
          ),
          const SizedBox(height: 8),
          Card(
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, mode) {
                return SwitchListTile(
                  secondary: const Icon(
                    Icons.dark_mode_outlined,
                    color: AppColors.primaryColor,
                  ),
                  title: Text('settings.dark_mode'.tr(context: context)),
                  value: mode == ThemeMode.dark,
                  activeThumbColor: AppColors.primaryColor,
                  onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'settings.language'.tr(context: context),
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: AppColors.greyColor),
          ),
          const SizedBox(height: 8),
          Card(
            child: RadioGroup<String>(
              groupValue: currentLocale,
              onChanged: (val) {
                if (val != null) context.setLocale(Locale(val));
              },
              child: Column(
                children: [
                  RadioListTile<String>(
                    title: Text('settings.english'.tr(context: context)),
                    value: 'en',
                    activeColor: AppColors.primaryColor,
                  ),
                  const Divider(height: 1),
                  RadioListTile<String>(
                    title: Text('settings.arabic'.tr(context: context)),
                    value: 'ar',
                    activeColor: AppColors.primaryColor,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'settings.security'.tr(context: context),
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: AppColors.greyColor),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.lock_outline,
                color: AppColors.primaryColor,
              ),
              title: Text('auth.change_password'.tr(context: context)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _showChangePasswordDialog(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChangePasswordDialog extends StatefulWidget {
  const _ChangePasswordDialog();

  @override
  State<_ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<_ChangePasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthPasswordChanged) {
          Navigator.of(context).pop();
          showSnackBar(
            msg: 'auth.password_changed'.tr(context: context),
            type: AnimatedSnackBarType.success,
            context: context,
          );
        } else if (state is AuthError) {
          showSnackBar(
            msg: state.message,
            type: AnimatedSnackBarType.error,
            context: context,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text('auth.change_password'.tr(context: context)),
          content: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppPasswordField(
                    hintText: 'auth.current_password'.tr(context: context),
                    controller: _currentCtrl,
                    validator: AppValidators.validatePassword,
                  ),
                  const SizedBox(height: 12),
                  AppPasswordField(
                    hintText: 'auth.new_password'.tr(context: context),
                    controller: _newCtrl,
                    validator: AppValidators.validatePassword,
                  ),
                  const SizedBox(height: 12),
                  AppPasswordField(
                    hintText: 'auth.confirm_new_password'.tr(context: context),
                    controller: _confirmCtrl,
                    validator: (v) =>
                        AppValidators.validateConfirmPassword(v, _newCtrl.text),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.of(context).pop(),
              child: Text('common.cancel'.tr(context: context)),
            ),
            SizedBox(
              width: 120,
              child: AppButton(
                text: 'common.save'.tr(context: context),
                isLoading: isLoading,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    context.read<AuthCubit>().changePassword(
                      currentPassword: _currentCtrl.text,
                      newPassword: _newCtrl.text,
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
