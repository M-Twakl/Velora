import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iti_final_project/core/helpers/app_colors.dart';
import 'package:iti_final_project/core/helpers/app_form_field.dart';
import 'package:iti_final_project/features/auth/controller/auth_cubit.dart';
import '../../core/helpers/app_toast.dart';

class ForgetPasswordDialog extends StatelessWidget {
   ForgetPasswordDialog({super.key, required this.cubit});

  final AuthCubit cubit;
  final resetEmailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: Text('Reset Password'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Enter your email address to receive a password reset link.'),
          SizedBox(height: 15),
          AppFormField(
              hintText: 'user@gmail.com',
              controller: resetEmailController
          )
        ],
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: AppColors.greyColor))
        ),
        BlocConsumer<AuthCubit,AuthState>(
          bloc: cubit,
          listener: (context, state){
            if (state is ResetPasswordSuccess){
              Navigator.of(context).pop();
              showSnackBar(msg: 'Reset link sent to your email!', type: AnimatedSnackBarType.success, context: context);
            }else if (state is ResetPasswordFailure){
              showSnackBar(msg: state.msg, type: AnimatedSnackBarType.error, context: context);
            }
          },
          builder: (context, state) {
            if (state is ResetPasswordLoading){
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            return ElevatedButton(
                onPressed: (){
                  final email = resetEmailController.text.trim();
                  if (email.isNotEmpty){
                    cubit.resetPassword(email);
                  }else {
                    showSnackBar(msg: 'Please enter your email', type: AnimatedSnackBarType.error, context: context);
                  }
                },
                child: Text('Send Link', style: TextStyle(color: AppColors.blackColor))
            );
          },
        )
      ],
    );
  }
}
