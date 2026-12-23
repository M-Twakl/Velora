import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/helpers/app_banner.dart';
import '../../../core/helpers/app_button.dart';
import '../../../core/helpers/app_colors.dart';
import '../../../core/helpers/app_form_field.dart';
import '../../../core/helpers/app_password_field.dart';
import '../../../core/helpers/app_text_styles.dart';
import '../../../core/helpers/app_toast.dart';
import '../../../core/helpers/auth_screen_row.dart';
import '../../../core/helpers/auth_screen_text.dart';
import '../../home_nav/view.dart';
import '../../widgets/social_button.dart';
import '../controller/auth_cubit.dart';
import '../login/login_view.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: AppColors.whiteColor,
          body: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              // toast
              if (state is SignupFailure){
                showSnackBar(msg: state.msg, type: AnimatedSnackBarType.error, context: context);
              }
              if (state is SignupSuccess){
                showSnackBar(msg: "Account Created", type: AnimatedSnackBarType.success, context: context);
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>HomeNav()));
              }
            },
            builder: (context, state) {
              final cubit = context.read<AuthCubit>();
              if(state is SignupLoading){
                return Center(
                  child: CircularProgressIndicator(color: AppColors.primaryColor),
                );
              }
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 40),
                        AppBanner(isStatic: true),
                        SizedBox(height: 40),
                        AuthScreenText(text: 'Email'),
                        SizedBox(height: 8),
                        AppFormField(
                            hintText: 'user@gmail.com',
                            controller: cubit.emailControl
                        ),
                        SizedBox(height: 24),
                        AuthScreenText(text: 'Password'),
                        SizedBox(height: 8),
                        AppPasswordField(
                            hintText: '*********',
                            controller: cubit.passwordControl
                        ),
                        SizedBox(height: 24),
                        AuthScreenText(text: 'Confirm Password'),
                        SizedBox(height: 8),
                        AppPasswordField(
                            hintText: '*********',
                            controller: cubit.confirmPassword
                        ),
                        SizedBox(height: 45),
                        AppButton(
                          text: 'Create Account',
                          onPressed: () {
                            final email = cubit.emailControl.text;
                            final password = cubit.passwordControl.text;
                            final invalidEmailChars = RegExp(r'[^a-zA-Z0-9@._-]');
                            
                            if(invalidEmailChars.hasMatch(email)){
                              showSnackBar(
                                  msg: 'Invalid email: spaces or special characters are not allowed.',
                                  type: AnimatedSnackBarType.error,
                                  context: context
                              );
                              return;
                            }

                            if(password.length < 8){
                              showSnackBar(
                                  msg: 'Password must be at least 8 characters',
                                  type: AnimatedSnackBarType.error,
                                  context: context
                              );
                              return;
                            }
                            cubit.signUp();
                          },
                        ),
                        SizedBox(height: 99),
                        AuthScreenRow(text: 'Already have an account?', textButton: 'Login', routeScreen: LoginScreen()),
                        SizedBox(height: 30),
                        Row(
                          children: [
                            Expanded(child: Divider(color: AppColors.greyColor, thickness: 1,)),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text('Or continue with', style: AppTextStyles.kText14Grey),
                            ),
                            Expanded(child: Divider(color: AppColors.greyColor, thickness: 1,))
                          ],
                        ),
                        SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SocialLoginButton(
                              icon: 'assets/icons/google.svg',
                              onTap: () => cubit.signInWithGoogle(),
                            ),
                            SizedBox(width: 10),
                            SocialLoginButton(
                              icon: 'assets/icons/facebook.svg',
                              onTap: () => cubit.signInWithFacebook(),
                            ),
                            SizedBox(width: 10),
                            SocialLoginButton(
                              icon: 'assets/icons/microsoft.svg',
                              onTap: () => cubit.signInWithMicrosoft(),
                            )
                          ],
                        ),
                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              );
            },
          )
      ),
    );
  }
}