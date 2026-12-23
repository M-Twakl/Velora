import '../../../../core/utils/result.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;
  LoginUseCase(this._repository);

  Future<Result<UserEntity>> call({
    required String email,
    required String password,
    required bool rememberMe,
  }) {
    return _repository.loginWithEmail(
      email: email.trim(),
      password: password,
      rememberMe: rememberMe,
    );
  }
}

class RegisterUseCase {
  final AuthRepository _repository;
  RegisterUseCase(this._repository);

  Future<Result<UserEntity>> call({
    required String email,
    required String password,
  }) {
    return _repository.registerWithEmail(
      email: email.trim(),
      password: password,
    );
  }
}

class GoogleSignInUseCase {
  final AuthRepository _repository;
  GoogleSignInUseCase(this._repository);

  Future<Result<UserEntity>> call() => _repository.signInWithGoogle();
}

class FacebookSignInUseCase {
  final AuthRepository _repository;
  FacebookSignInUseCase(this._repository);

  Future<Result<UserEntity>> call() => _repository.signInWithFacebook();
}

class MicrosoftSignInUseCase {
  final AuthRepository _repository;
  MicrosoftSignInUseCase(this._repository);

  Future<Result<UserEntity>> call() => _repository.signInWithMicrosoft();
}

class ResetPasswordUseCase {
  final AuthRepository _repository;
  ResetPasswordUseCase(this._repository);

  Future<Result<void>> call(String email) =>
      _repository.sendPasswordResetEmail(email.trim());
}

class ChangePasswordUseCase {
  final AuthRepository _repository;
  ChangePasswordUseCase(this._repository);

  Future<Result<void>> call({
    required String currentPassword,
    required String newPassword,
  }) {
    return _repository.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }
}

class LogoutUseCase {
  final AuthRepository _repository;
  LogoutUseCase(this._repository);

  Future<Result<void>> call() => _repository.logout();
}

class CheckAuthStatusUseCase {
  final AuthRepository _repository;
  CheckAuthStatusUseCase(this._repository);

  Future<Result<UserEntity?>> call() => _repository.checkAuthStatus();
}
