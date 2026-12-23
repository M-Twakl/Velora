import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';

class UserProfileEntity extends Equatable {
  final String uid;
  final String email;
  final String displayName;
  final String? photoUrl;

  const UserProfileEntity({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoUrl,
  });

  UserProfileEntity copyWith({String? displayName, String? photoUrl}) {
    return UserProfileEntity(
      uid: uid,
      email: email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  @override
  List<Object?> get props => [uid, email, displayName, photoUrl];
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
  final FirebaseStorage _storage;

  ProfileRepositoryImpl({
    required FirebaseAuth auth,
    required FirebaseFirestore firestore,
    required FirebaseStorage storage,
  }) : _auth = auth,
       _firestore = firestore,
       _storage = storage;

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
          'Velora User';
      final photo = (data?['photoUrl'] as String?) ?? user.photoURL;
      return Success(
        UserProfileEntity(
          uid: user.uid,
          email: user.email ?? '',
          displayName: name,
          photoUrl: photo,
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
      String? photoUrl = user.photoURL;
      if (imageFile != null) {
        final ref = _storage.ref('users/${user.uid}/avatar.jpg');
        await ref.putFile(imageFile);
        photoUrl = await ref.getDownloadURL();
        await user.updatePhotoURL(photoUrl);
      }
      final trimmedName = displayName.trim();
      await user.updateDisplayName(trimmedName);

      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': user.email ?? '',
        'displayName': trimmedName,
        'photoUrl': ?photoUrl,
        'updatedAt': DateTime.now().toIso8601String(),
      }, SetOptions(merge: true));

      return Success(
        UserProfileEntity(
          uid: user.uid,
          email: user.email ?? '',
          displayName: trimmedName,
          photoUrl: photoUrl,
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
