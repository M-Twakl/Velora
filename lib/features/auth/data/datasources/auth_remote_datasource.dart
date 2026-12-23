import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> loginWithEmail(String email, String password);
  Future<UserModel> registerWithEmail(String email, String password);
  Future<UserModel> signInWithGoogle();
  Future<UserModel> signInWithFacebook();
  Future<UserModel> signInWithMicrosoft();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
}

class AuthCanceledException implements Exception {}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;

  AuthRemoteDataSourceImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
    GoogleSignIn? googleSignIn,
    FacebookAuth? facebookAuth,
  }) : _firebaseAuth = firebaseAuth,
       _firestore = firestore,
       _googleSignIn = googleSignIn ?? GoogleSignIn(),
       _facebookAuth = facebookAuth ?? FacebookAuth.instance;

  Future<UserModel> _syncUserDoc(User user) async {
    final model = UserModel.fromFirebaseUser(user);
    try {
      final docRef = _firestore.collection('users').doc(user.uid);
      final snap = await docRef.get();
      if (!snap.exists) {
        await docRef.set({
          ...model.toFirestore(),
          'createdAt': FieldValue.serverTimestamp(),
        });
        return model;
      }
      final data = snap.data() ?? {};
      return UserModel.fromFirestore(
        data,
        user.uid,
        hasPasswordProvider: model.hasPasswordProvider,
      );
    } catch (_) {
      return model;
    }
  }

  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _syncUserDoc(credential.user!);
  }

  @override
  Future<UserModel> registerWithEmail(String email, String password) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _syncUserDoc(credential.user!);
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) throw AuthCanceledException();
    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    final userCredential = await _firebaseAuth.signInWithCredential(credential);
    return _syncUserDoc(userCredential.user!);
  }

  @override
  Future<UserModel> signInWithFacebook() async {
    final result = await _facebookAuth.login();
    if (result.status == LoginStatus.cancelled) {
      throw AuthCanceledException();
    }
    if (result.status != LoginStatus.success || result.accessToken == null) {
      throw FirebaseAuthException(
        code: 'facebook-auth-failed',
        message: result.message,
      );
    }
    final credential = FacebookAuthProvider.credential(
      result.accessToken!.tokenString,
    );
    final userCredential = await _firebaseAuth.signInWithCredential(credential);
    return _syncUserDoc(userCredential.user!);
  }

  @override
  Future<UserModel> signInWithMicrosoft() async {
    final provider = OAuthProvider('microsoft.com')
      ..addScope('user.read')
      ..setCustomParameters({'prompt': 'select_account'});
    final userCredential = await _firebaseAuth.signInWithProvider(provider);
    return _syncUserDoc(userCredential.user!);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) {
    return _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final user = _firebaseAuth.currentUser;
    if (user == null || user.email == null) {
      throw FirebaseAuthException(code: 'user-not-found');
    }
    final cred = EmailAuthProvider.credential(
      email: user.email!,
      password: currentPassword,
    );
    await user.reauthenticateWithCredential(cred);
    await user.updatePassword(newPassword);
  }

  @override
  Future<void> logout() async {
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut().catchError((_) => null),
      _facebookAuth.logOut().catchError((_) {}),
    ]);
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return null;
    try {
      await user.reload();
    } catch (_) {}
    final refreshed = _firebaseAuth.currentUser;
    if (refreshed == null) return null;
    return _syncUserDoc(refreshed);
  }
}
