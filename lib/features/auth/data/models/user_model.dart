import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.email,
    required super.displayName,
    super.photoUrl,
    super.hasPasswordProvider,
  });

  factory UserModel.fromFirebaseUser(User user) {
    final hasPassword = user.providerData.any(
      (info) => info.providerId == 'password',
    );
    return UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName?.trim().isNotEmpty == true
          ? user.displayName!.trim()
          : (user.email?.split('@').first ?? 'Velora User'),
      photoUrl: user.photoURL,
      hasPasswordProvider: hasPassword,
    );
  }

  factory UserModel.fromFirestore(
    Map<String, dynamic> map,
    String uid, {
    bool hasPasswordProvider = true,
  }) {
    return UserModel(
      uid: uid,
      email: (map['email'] as String?) ?? '',
      displayName: (map['displayName'] as String?) ?? 'Velora User',
      photoUrl: map['photoUrl'] as String?,
      hasPasswordProvider: hasPasswordProvider,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'updatedAt': DateTime.now().toIso8601String(),
    };
  }
}
