import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/helpers/app_colors.dart';
import '../../core/helpers/app_text_styles.dart';
import '../../core/helpers/cache_helper.dart';
import '../auth/login/login_view.dart';

class LogoutWarning extends StatelessWidget {
  const LogoutWarning({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: AppColors.redColor, size: 65),
            SizedBox(height: 16),
            Text(
              'Logout?',
              style: AppTextStyles.kText20Black,
            ),
            SizedBox(height: 8),
            Text(
              'Are you sure you want to logout?',
              style: AppTextStyles.kText18Grey,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.redColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                onPressed: () async{
                  await CacheHelper.deleteToken();
                  await FirebaseAuth.instance.signOut();

                  if (context.mounted) {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                        (Route<dynamic> route) => false
                    );
                  }
                },
                child: Text(
                  'Yes, Sign Out',
                  style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade300, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'No, Cancel',
                  style: AppTextStyles.kText18Black,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
