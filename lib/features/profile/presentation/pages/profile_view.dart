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
      appBar: AppBar(title: Text('nav.account'.tr())),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, profileState) {
                final authState = context.read<AuthCubit>().state;
                String name = 'Velora User';
                String email = '';
                String? photoUrl;

                if (profileState is ProfileLoaded) {
                  name = profileState.profile.displayName;
                  email = profileState.profile.email;
                  photoUrl = profileState.profile.photoUrl;
                } else if (authState is AuthAuthenticated) {
                  name = authState.user.displayName;
                  email = authState.user.email;
                  photoUrl = authState.user.photoUrl;
                }

                return Column(
                  children: [
                    CircleAvatar(
                      radius: 48,
                      backgroundColor: AppColors.primaryColor.withValues(
                        alpha: 0.15,
                      ),
                      backgroundImage: photoUrl != null && photoUrl.isNotEmpty
                          ? CachedNetworkImageProvider(photoUrl)
                          : null,
                      child: photoUrl == null || photoUrl.isEmpty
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
              title: 'profile.profile'.tr(),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const EditProfileScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.favorite_border,
              title: 'profile.wishlist'.tr(),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WishlistScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.receipt_long_outlined,
              title: 'profile.orders'.tr(),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const OrdersScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.settings_outlined,
              title: 'profile.settings'.tr(),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.mail_outline,
              title: 'profile.contact'.tr(),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SupportScreen()),
              ),
            ),
            ProfileItem(
              icon: Icons.share_outlined,
              title: 'profile.share_app'.tr(),
              onTap: () => SharePlus.instance.share(
                ShareParams(text: 'profile.share_message'.tr()),
              ),
            ),
            ProfileItem(
              icon: Icons.help_outline,
              title: 'profile.help'.tr(),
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
                'profile.sign_out'.tr(),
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
