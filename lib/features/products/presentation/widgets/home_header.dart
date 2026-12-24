import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback onSearchTap;

  const HomeHeader({super.key, required this.onSearchTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, profileState) {
                  final authState = context.read<AuthCubit>().state;
                  String displayName = 'home.welcome'.tr(context: context);
                  ImageProvider? avatarImage;

                  if (profileState is ProfileLoaded) {
                    displayName = profileState.profile.displayName;
                    final photoPath = profileState.profile.photoPath;
                    if (photoPath != null && photoPath.isNotEmpty) {
                      avatarImage = FileImage(File(photoPath));
                    }
                  }
                  if (avatarImage == null && authState is AuthAuthenticated) {
                    final photoUrl = authState.user.photoUrl;
                    if (photoUrl != null && photoUrl.isNotEmpty) {
                      avatarImage = CachedNetworkImageProvider(photoUrl);
                    }
                  }

                  return Expanded(
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.primaryColor.withValues(
                            alpha: 0.15,
                          ),
                          backgroundImage: avatarImage,
                          child: avatarImage == null
                              ? const Icon(
                                  Icons.person,
                                  color: AppColors.primaryColor,
                                )
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'home.hello'.tr(context: context),
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: AppColors.greyColor),
                              ),
                              Text(
                                displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              Material(
                color: isDark ? AppColors.darkCard : AppColors.greyShade200,
                shape: const CircleBorder(),
                child: IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (_) => Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.notifications_none,
                              size: 48,
                              color: AppColors.primaryColor,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'home.notifications'.tr(context: context),
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'home.no_notifications'.tr(context: context),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.notifications_outlined),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          InkWell(
            onTap: onSearchTap,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.greyShade200,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: AppColors.greyColor),
                  const SizedBox(width: 10),
                  Text(
                    'home.search_here'.tr(context: context),
                    style: const TextStyle(color: AppColors.greyColor),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
