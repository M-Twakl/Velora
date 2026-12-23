import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/helpers/app_banner.dart';
import '../../core/helpers/app_colors.dart';
import '../../core/helpers/app_text_styles.dart';
import '../home_nav/screens/search_view.dart';


class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  User? currentUser;

  @override
  void initState() {
    super.initState();

    currentUser = FirebaseAuth.instance.currentUser;
  }

  void showNameDialog() {
    final TextEditingController nameControl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Text('Welcome!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Please enter your name'),
              SizedBox(height: 15),
              TextField(
                controller: nameControl,
                decoration: InputDecoration(
                  hintText: 'Your Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.greyColor),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
              ),
              onPressed: () async {
                final newName = nameControl.text.trim();
                if (newName.isNotEmpty && currentUser != null) {
                  await currentUser!.updateDisplayName(newName);
                  await currentUser!.reload();
                  setState(() {
                    currentUser = FirebaseAuth.instance.currentUser;
                  });
                  if (context.mounted) Navigator.of(context).pop();
                }
              },
              child: Text('Save', style: AppTextStyles.kText14White),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final String displayName =
        (currentUser?.displayName != null &&
            currentUser!.displayName!.isNotEmpty)
        ? currentUser!.displayName!
        : 'Add your name';

    return Column(
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.greyShade200,
              backgroundImage: currentUser?.photoURL != null
                  ? NetworkImage(currentUser!.photoURL!)
                  : null,
              child: currentUser?.photoURL == null
                  ? Icon(Icons.person, size: 30, color: AppColors.greyShade400)
                  : null,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hello!', style: AppTextStyles.kText14Grey),
                  GestureDetector(
                    onTap: () {
                      if (currentUser?.displayName == null ||
                          currentUser!.displayName!.isEmpty) {
                        showNameDialog();
                      }
                    },
                    child: Text(
                      displayName,
                      style: AppTextStyles.kText18Black.copyWith(
                        color:
                            (currentUser?.displayName == null ||
                                currentUser!.displayName!.isEmpty)
                            ? AppColors.primaryColor
                            : AppColors.blackColor,
                        decoration:
                            (currentUser?.displayName == null ||
                                currentUser!.displayName!.isEmpty)
                            ? TextDecoration.underline
                            : TextDecoration.none,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_none,
                color: AppColors.blackColor,
                size: 28,
              ),
            ),
          ],
        ),
        SizedBox(height: 25),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(30),
          ),
          child: TextField(
            readOnly: true,
            onTap: (){
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
            decoration: InputDecoration(
              hintText: 'Search here',
              hintStyle: TextStyle(color: Colors.grey),
              prefixIcon: Icon(Icons.search, color: Colors.grey, size: 28),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        SizedBox(height: 25),
        AppBanner(),
      ],
    );
  }
}
