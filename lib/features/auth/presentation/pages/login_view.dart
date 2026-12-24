import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_form_field.dart';
import '../../../../core/widgets/app_password_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../home_nav/presentation/pages/home_nav_view.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_screen_row.dart';
import '../widgets/auth_screen_text.dart';
import '../widgets/forget_password_dialog.dart';
import '../widgets/social_button.dart';
import 'register_view.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().login(
        email: _emailController.text,
        password: _passwordController.text,
        rememberMe: _rememberMe,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            showSnackBar(
              msg: state.message,
              type: AnimatedSnackBarType.error,
              context: context,
            );
          } else if (state is AuthAuthenticated) {
            showSnackBar(
              msg: 'auth.login_success'.tr(context: context),
              type: AnimatedSnackBarType.success,
              context: context,
            );
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const HomeNav()),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;
          final cubit = context.read<AuthCubit>();

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 24),
                    Text(
                      'app_name'.tr(context: context),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 36),
                    AuthScreenText(text: 'auth.email'.tr(context: context)),
                    const SizedBox(height: 8),
                    AppFormField(
                      hintText: 'auth.email_hint'.tr(context: context),
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: AppValidators.validateEmail,
                    ),
                    const SizedBox(height: 18),
                    AuthScreenText(text: 'auth.password'.tr(context: context)),
                    const SizedBox(height: 8),
                    AppPasswordField(
                      hintText: 'auth.password_hint'.tr(context: context),
                      controller: _passwordController,
                      textInputAction: TextInputAction.done,
                      validator: AppValidators.validatePassword,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: _rememberMe,
                              activeColor: AppColors.primaryColor,
                              onChanged: isLoading
                                  ? null
                                  : (value) => setState(
                                      () => _rememberMe = value ?? false,
                                    ),
                            ),
                            Text('auth.remember_me'.tr(context: context)),
                          ],
                        ),
                        TextButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => BlocProvider.value(
                                      value: cubit,
                                      child: ForgetPasswordDialog(
                                        initialEmail: _emailController.text
                                            .trim(),
                                      ),
                                    ),
                                  );
                                },
                          child: Text(
                            'auth.forgot_password'.tr(context: context),
                            style: AppTextStyles.kText14Primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    AppButton(
                      text: 'auth.sign_in'.tr(context: context),
                      isLoading: isLoading,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 28),
                    AuthScreenRow(
                      text1: 'auth.dont_have_account'.tr(context: context),
                      text2: 'auth.sign_up'.tr(context: context),
                      onTap: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const RegisterScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'auth.or_continue_with'.tr(context: context),
                            style: AppTextStyles.kText14Grey,
                          ),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SocialLoginButton(
                          iconPath: 'assets/icons/google.svg',
                          onTap: isLoading ? () {} : cubit.signInWithGoogle,
                        ),
                        const SizedBox(width: 24),
                        SocialLoginButton(
                          iconPath: 'assets/icons/facebook.svg',
                          onTap: isLoading ? () {} : cubit.signInWithFacebook,
                        ),
                        const SizedBox(width: 24),
                        SocialLoginButton(
                          iconPath: 'assets/icons/microsoft.svg',
                          onTap: isLoading ? () {} : cubit.signInWithMicrosoft,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
