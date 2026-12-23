import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Result<UserEntity>> loginWithEmail({
    required String email,
    required String password,
    required bool rememberMe,
  });

  Future<Result<UserEntity>> registerWithEmail({
    required String email,
    required String password,
  });

  Future<Result<UserEntity>> signInWithGoogle();
  Future<Result<UserEntity>> signInWithFacebook();
  Future<Result<UserEntity>> signInWithMicrosoft();
  Future<Result<void>> sendPasswordResetEmail(String email);
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });
  Future<Result<void>> logout();
  Future<Result<UserEntity?>> checkAuthStatus();
}
