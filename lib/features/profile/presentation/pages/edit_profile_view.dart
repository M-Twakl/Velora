import 'dart:io';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_form_field.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../cubit/profile_cubit.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  File? _pickedImage;

  @override
  void initState() {
    super.initState();
    final state = context.read<ProfileCubit>().state;
    if (state is ProfileLoaded) {
      _nameController.text = state.profile.displayName;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 600,
    );
    if (picked != null && mounted) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('profile.edit_profile'.tr(context: context))),
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdated) {
            showSnackBar(
              msg: 'profile.profile_updated'.tr(context: context),
              type: AnimatedSnackBarType.success,
              context: context,
            );
            Navigator.of(context).pop();
          } else if (state is ProfileError) {
            showSnackBar(
              msg: state.message,
              type: AnimatedSnackBarType.error,
              context: context,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is ProfileLoading;
          final photoPath = state is ProfileLoaded
              ? state.profile.photoPath
              : null;
          final authState = context.read<AuthCubit>().state;
          final remotePhotoUrl = authState is AuthAuthenticated
              ? authState.user.photoUrl
              : null;
          final ImageProvider? currentPhoto =
              photoPath != null && photoPath.isNotEmpty
              ? FileImage(File(photoPath))
              : (remotePhotoUrl != null && remotePhotoUrl.isNotEmpty
                    ? CachedNetworkImageProvider(remotePhotoUrl)
                    : null);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: isLoading ? null : _pickImage,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 56,
                          backgroundColor: AppColors.primaryColor.withValues(
                            alpha: 0.15,
                          ),
                          backgroundImage: _pickedImage != null
                              ? FileImage(_pickedImage!)
                              : currentPhoto,
                          child: _pickedImage == null &&
                                  currentPhoto == null
                              ? const Icon(
                                  Icons.person,
                                  size: 56,
                                  color: AppColors.primaryColor,
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: AppColors.primaryColor,
                            child: const Icon(
                              Icons.camera_alt,
                              size: 18,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: isLoading ? null : _pickImage,
                    child: Text('profile.change_photo'.tr(context: context)),
                  ),
                  const SizedBox(height: 20),
                  AppFormField(
                    hintText: 'home.your_name'.tr(context: context),
                    controller: _nameController,
                    validator: AppValidators.validateRequired,
                  ),
                  const SizedBox(height: 28),
                  AppButton(
                    text: 'common.save'.tr(context: context),
                    isLoading: isLoading,
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        context.read<ProfileCubit>().updateProfile(
                          displayName: _nameController.text,
                          imageFile: _pickedImage,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
