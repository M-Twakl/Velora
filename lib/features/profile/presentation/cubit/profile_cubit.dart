import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';

class UserProfileEntity extends Equatable {
  final String uid;
  final String email;
  final String displayName;
  final String? photoPath;

  const UserProfileEntity({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoPath,
  });

  UserProfileEntity copyWith({String? displayName, String? photoPath}) {
    return UserProfileEntity(
      uid: uid,
      email: email,
      displayName: displayName ?? this.displayName,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  List<Object?> get props => [uid, email, displayName, photoPath];
}

abstract class ProfileRepository {
  Future<Result<UserProfileEntity>> getProfile();
  Future<Result<UserProfileEntity>> updateProfile({
    required String displayName,
    File? imageFile,
  });
}

class ProfileRepositoryImpl implements ProfileRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final SharedPreferences _preferences;

  ProfileRepositoryImpl({
    required FirebaseAuth auth,
    required FirebaseFirestore firestore,
    required SharedPreferences preferences,
  }) : _auth = auth,
       _firestore = firestore,
       _preferences = preferences;

  String _photoKey(String uid) => 'profile_photo_path_$uid';

  @override
  Future<Result<UserProfileEntity>> getProfile() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        return Error(AuthFailure('auth.errors.user_not_found'.tr()));
      }
      final doc = await _firestore.collection('users').doc(user.uid).get();
      final data = doc.data();
      final name =
          (data?['displayName'] as String?) ??
          user.displayName ??
          user.email?.split('@').first ??
          '';
      var photoPath = _preferences.getString(_photoKey(user.uid));
      if (photoPath != null && !await File(photoPath).exists()) {
        await _preferences.remove(_photoKey(user.uid));
        photoPath = null;
      }
      return Success(
        UserProfileEntity(
          uid: user.uid,
          email: user.email ?? '',
          displayName: name,
          photoPath: photoPath,
        ),
      );
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<UserProfileEntity>> updateProfile({
    required String displayName,
    File? imageFile,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        return Error(AuthFailure('auth.errors.user_not_found'.tr()));
      }
      String? photoPath = _preferences.getString(_photoKey(user.uid));
      if (imageFile != null) {
        final directory = await getApplicationSupportDirectory();
        final photoDirectory = Directory(
          '${directory.path}/profile_photos/${user.uid}',
        );
        await photoDirectory.create(recursive: true);
        final rawExtension = imageFile.path.split('.').last.toLowerCase();
        final extension = RegExp(r'^[a-z0-9]{1,8}$').hasMatch(rawExtension)
            ? rawExtension
            : 'jpg';
        final destination = File('${photoDirectory.path}/avatar.$extension');
        await imageFile.copy(destination.path);
        photoPath = destination.path;
        await _preferences.setString(_photoKey(user.uid), photoPath);
      }
      final trimmedName = displayName.trim();
      await user.updateDisplayName(trimmedName);

      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': user.email ?? '',
        'displayName': trimmedName,
        'updatedAt': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));

      return Success(
        UserProfileEntity(
          uid: user.uid,
          email: user.email ?? '',
          displayName: trimmedName,
          photoPath: photoPath,
        ),
      );
    } catch (_) {
      return Error(ServerFailure('common.error_generic'.tr()));
    }
  }
}

sealed class ProfileState extends Equatable {
  const ProfileState();
  @override
  List<Object?> get props => [];
}

final class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

final class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

final class ProfileLoaded extends ProfileState {
  final UserProfileEntity profile;
  const ProfileLoaded(this.profile);
  @override
  List<Object?> get props => [profile];
}

final class ProfileUpdated extends ProfileState {
  final UserProfileEntity profile;
  const ProfileUpdated(this.profile);
  @override
  List<Object?> get props => [profile];
}

final class ProfileError extends ProfileState {
  final String message;
  const ProfileError(this.message);
  @override
  List<Object?> get props => [message];
}

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _repository;

  ProfileCubit(this._repository) : super(const ProfileInitial());

  Future<void> loadProfile() async {
    emit(const ProfileLoading());
    final res = await _repository.getProfile();
    res.fold(
      onFailure: (f) => emit(ProfileError(f.message)),
      onSuccess: (p) => emit(ProfileLoaded(p)),
    );
  }

  Future<void> updateProfile({
    required String displayName,
    File? imageFile,
  }) async {
    emit(const ProfileLoading());
    final res = await _repository.updateProfile(
      displayName: displayName,
      imageFile: imageFile,
    );
    res.fold(
      onFailure: (f) => emit(ProfileError(f.message)),
      onSuccess: (p) {
        emit(ProfileUpdated(p));
        emit(ProfileLoaded(p));
      },
    );
  }
}
