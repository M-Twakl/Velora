import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final SecureStorageService _storage;

  AuthRepositoryImpl(this._remote, this._storage);

  String _mapFirebaseCode(FirebaseAuthException e) {
    return switch (e.code) {
      'invalid-credential' => 'auth.errors.invalid_credential'.tr(),
      'user-not-found' => 'auth.errors.user_not_found'.tr(),
      'wrong-password' => 'auth.errors.wrong_password'.tr(),
      'email-already-in-use' => 'auth.errors.email_already_in_use'.tr(),
      'weak-password' => 'auth.errors.weak_password'.tr(),
      'too-many-requests' => 'auth.errors.too_many_requests'.tr(),
      'user-disabled' => 'auth.errors.user_disabled'.tr(),
      'requires-recent-login' => 'auth.reauth_required'.tr(),
      _ => 'common.error_generic'.tr(),
    };
  }

  Future<Result<UserEntity>> _runAuth(
    Future<UserEntity> Function() action, {
    bool persistToken = true,
  }) async {
    try {
      final user = await action();
      if (persistToken) {
        await _storage.saveToken(user.uid);
      } else {
        await _storage.deleteToken();
      }
      return Success(user);
    } on AuthCanceledException {
      return Error(AuthFailure('auth.social_canceled'.tr()));
    } on FirebaseAuthException catch (e) {
      return Error(AuthFailure(_mapFirebaseCode(e)));
    } catch (_) {
      return Error(AuthFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<UserEntity>> loginWithEmail({
    required String email,
    required String password,
    required bool rememberMe,
  }) {
    return _runAuth(
      () => _remote.loginWithEmail(email, password),
      persistToken: rememberMe,
    );
  }

  @override
  Future<Result<UserEntity>> registerWithEmail({
    required String email,
    required String password,
  }) {
    return _runAuth(() => _remote.registerWithEmail(email, password));
  }

  @override
  Future<Result<UserEntity>> signInWithGoogle() =>
      _runAuth(_remote.signInWithGoogle);

  @override
  Future<Result<UserEntity>> signInWithFacebook() =>
      _runAuth(_remote.signInWithFacebook);

  @override
  Future<Result<UserEntity>> signInWithMicrosoft() =>
      _runAuth(_remote.signInWithMicrosoft);

  @override
  Future<Result<void>> sendPasswordResetEmail(String email) async {
    try {
      await _remote.sendPasswordResetEmail(email);
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Error(AuthFailure(_mapFirebaseCode(e)));
    } catch (_) {
      return Error(AuthFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await _remote.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
      return const Success(null);
    } on FirebaseAuthException catch (e) {
      return Error(AuthFailure(_mapFirebaseCode(e)));
    } catch (_) {
      return Error(AuthFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _remote.logout();
      await _storage.deleteToken();
      return const Success(null);
    } catch (_) {
      return Error(AuthFailure('common.error_generic'.tr()));
    }
  }

  @override
  Future<Result<UserEntity?>> checkAuthStatus() async {
    try {
      final token = await _storage.getToken();
      if (token == null || token.isEmpty) {
        return const Success(null);
      }
      final user = await _remote.getCurrentUser();
      if (user == null) {
        await _storage.deleteToken();
        return const Success(null);
      }
      return Success(user);
    } catch (_) {
      return const Success(null);
    }
  }
}
