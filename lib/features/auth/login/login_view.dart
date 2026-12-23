import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_final_project/core/helpers/auth_screen_row.dart';
import 'package:iti_final_project/core/helpers/auth_screen_text.dart';
import 'package:iti_final_project/features/widgets/forgetpassword_dialog.dart';
import 'package:iti_final_project/features/widgets/social_button.dart';
import '../../../core/helpers/app_banner.dart';
import '../../../core/helpers/app_button.dart';
import '../../../core/helpers/app_colors.dart';
import '../../../core/helpers/app_form_field.dart';
import '../../../core/helpers/app_password_field.dart';
import '../../../core/helpers/app_text_styles.dart';
import '../../../core/helpers/app_toast.dart';
import '../../home_nav/view.dart';
import '../controller/auth_cubit.dart';
import '../register/register_view.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
          body: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              // toast
              if (state is LoginFailure){
                showSnackBar(msg: state.msg, type: AnimatedSnackBarType.error, context: context);
              }
              if (state is LoginSuccess){
                showSnackBar(msg: "Login Success", type: AnimatedSnackBarType.success, context: context);
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>HomeNav()));
              }
            },
            builder: (context, state) {
              final cubit = context.read<AuthCubit>();
              if(state is LoginLoading){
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
                        SizedBox(height: 40,),
                        AuthScreenText(text: 'Enter your name'),
                        SizedBox(height: 8),
                        AppFormField(
                            hintText: 'User Name',
                            controller: cubit.emailControl
                        ),
                        SizedBox(height: 24),
                        AuthScreenText(text: 'Password'),
                        SizedBox(height: 8),
                        AppPasswordField(
                            hintText: 'Enter your password',
                            controller: cubit.passwordControl
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Checkbox(
                                    value: cubit.isRememberMe,
                                    onChanged: (value) {
                                      if (value != null) {
                                        cubit.toggleRememberMe(value);
                                      }
                                    },
                                    activeColor: AppColors.primaryColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    side: BorderSide(color: AppColors.babyBlue),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Remember me',
                                  style: AppTextStyles.kText12Black,
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                showDialog(
                                    context: context,
                                    builder: (context){
                                      return ForgetPasswordDialog(cubit: cubit);
                                    }
                                );
                              },
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(
                                'Forget password?',
                                style: AppTextStyles.kText12Black.copyWith(
                                  decoration: TextDecoration.underline
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 40),
                        AppButton(
                          text: 'Sign In',
                          onPressed: () => cubit.login(),
                        ),
                        SizedBox(height: 13),
                        AuthScreenRow(text: 'Don’t have an account?', textButton: 'Sign up', routeScreen: RegisterScreen()),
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