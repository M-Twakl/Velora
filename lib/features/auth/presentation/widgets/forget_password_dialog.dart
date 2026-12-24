import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_form_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class ForgetPasswordDialog extends StatefulWidget {
  final String initialEmail;

  const ForgetPasswordDialog({super.key, this.initialEmail = ''});

  @override
  State<ForgetPasswordDialog> createState() => _ForgetPasswordDialogState();
}

class _ForgetPasswordDialogState extends State<ForgetPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthPasswordResetSent) {
          Navigator.of(context).pop();
          showSnackBar(
            msg: 'auth.reset_link_sent'.tr(context: context),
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
          title: Text('auth.reset_password_title'.tr(context: context)),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'auth.reset_password_subtitle'.tr(context: context),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                AppFormField(
                  controller: _emailController,
                  hintText: 'auth.email_hint'.tr(context: context),
                  keyboardType: TextInputType.emailAddress,
                  validator: AppValidators.validateEmail,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.of(context).pop(),
              child: Text('common.cancel'.tr(context: context)),
            ),
            SizedBox(
              width: 130,
              child: AppButton(
                text: 'auth.send_link'.tr(context: context),
                isLoading: isLoading,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    context.read<AuthCubit>().resetPassword(
                      _emailController.text,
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
