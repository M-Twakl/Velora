import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../auth/presentation/widgets/logout_warning.dart';
import '../../../orders/presentation/pages/orders_view.dart';
import '../../../wishlist/presentation/pages/wishlist_view.dart';
import '../cubit/profile_cubit.dart';
import '../widgets/profile_item.dart';
import 'edit_profile_view.dart';
import 'settings_view.dart';
import 'support_view.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('nav.account'.tr(context: context))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, profileState) {
                final authState = context.read<AuthCubit>().state;
                String name = 'profile.default_name'.tr(context: context);
                String email = '';
                ImageProvider? avatarImage;

                if (profileState is ProfileLoaded) {
                  name = profileState.profile.displayName.isNotEmpty
                      ? profileState.profile.displayName
                      : 'profile.default_name'.tr(context: context);
                  email = profileState.profile.email;
                  final photoPath = profileState.profile.photoPath;
                  if (photoPath != null && photoPath.isNotEmpty) {
                    avatarImage = FileImage(File(photoPath));
                  }
                }
                if (avatarImage == null && authState is AuthAuthenticated) {
                  if (profileState is! ProfileLoaded) {
                    name = authState.user.displayName;
                    email = authState.user.email;
                  }
                  final photoUrl = authState.user.photoUrl;
                  if (photoUrl != null && photoUrl.isNotEmpty) {
                    avatarImage = CachedNetworkImageProvider(photoUrl);
                  }
                }

                return Column(
                  children: [
                    CircleAvatar(
                      radius: 48,
                      backgroundColor: AppColors.primaryColor.withValues(
                        alpha: 0.15,
                      ),
                      backgroundImage: avatarImage,
                      child: avatarImage == null
                          ? const Icon(
                              Icons.person,
                              size: 48,
                              color: AppColors.primaryColor,
                            )
                          : null,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (email.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        email,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.greyColor,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            ProfileItem(
              icon: Icons.person_outline,
              title: 'profile.profile'.tr(context: context),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.favorite_border,
              title: 'profile.wishlist'.tr(context: context),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WishlistScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.receipt_long_outlined,
              title: 'profile.orders'.tr(context: context),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const OrdersScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.settings_outlined,
              title: 'profile.settings'.tr(context: context),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.mail_outline,
              title: 'profile.contact'.tr(context: context),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SupportScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.share_outlined,
              title: 'profile.share_app'.tr(context: context),
              onTap: () => SharePlus.instance.share(
                ShareParams(text: 'profile.share_message'.tr(context: context)),
              ),
            ),
            ProfileItem(
              icon: Icons.help_outline,
              title: 'profile.help'.tr(context: context),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SupportScreen()),
              ),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => const LogoutWarning(),
                );
              },
              icon: const Icon(Icons.logout, color: AppColors.redColor),
              label: Text(
                'profile.sign_out'.tr(context: context),
                style: const TextStyle(
                  color: AppColors.redColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
