import 'package:flutter/material.dart';
import 'package:iti_final_project/core/helpers/app_text_styles.dart';

import '../../../../core/helpers/app_colors.dart';
import '../../../widgets/logout_warning.dart';
import '../../../widgets/profile_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.greyShade200,
              radius: 45,
              child: Icon(Icons.person, size: 60, color: AppColors.greyColor),
            ),
            SizedBox(height: 12),
            Text("Mohamed", style: AppTextStyles.kText20Black),
            SizedBox(height: 30),
            ProfileItem(icon: Icons.person, title: 'Profile', onTap: () {}),
            ProfileItem(icon: Icons.settings, title: 'Setting', onTap: () {}),
            ProfileItem(icon: Icons.email, title: 'Contact', onTap: () {}),
            ProfileItem(icon: Icons.share, title: 'Share App', onTap: () {}),
            ProfileItem(icon: Icons.help_outline, title: 'Help', onTap: () {}),
            Spacer(),
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  barrierColor: AppColors.blackColor,
                  builder: (BuildContext context) {
                    return LogoutWarning();
                  },
                );
              },
              child: Text(
                'Sign Out',
                style: TextStyle(
                  color: AppColors.redColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
