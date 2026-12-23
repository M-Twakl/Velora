import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/auth_usecases.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final GoogleSignInUseCase _googleSignInUseCase;
  final FacebookSignInUseCase _facebookSignInUseCase;
  final MicrosoftSignInUseCase _microsoftSignInUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final ChangePasswordUseCase _changePasswordUseCase;
  final LogoutUseCase _logoutUseCase;
  final CheckAuthStatusUseCase _checkAuthStatusUseCase;

  AuthCubit({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required GoogleSignInUseCase googleSignInUseCase,
    required FacebookSignInUseCase facebookSignInUseCase,
    required MicrosoftSignInUseCase microsoftSignInUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required ChangePasswordUseCase changePasswordUseCase,
    required LogoutUseCase logoutUseCase,
    required CheckAuthStatusUseCase checkAuthStatusUseCase,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _googleSignInUseCase = googleSignInUseCase,
       _facebookSignInUseCase = facebookSignInUseCase,
       _microsoftSignInUseCase = microsoftSignInUseCase,
       _resetPasswordUseCase = resetPasswordUseCase,
       _changePasswordUseCase = changePasswordUseCase,
       _logoutUseCase = logoutUseCase,
       _checkAuthStatusUseCase = checkAuthStatusUseCase,
       super(const AuthInitial());

  Future<void> checkAuthStatus() async {
    final result = await _checkAuthStatusUseCase();
    result.fold(
      onFailure: (_) => emit(const AuthUnauthenticated()),
      onSuccess: (user) {
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(const AuthUnauthenticated());
        }
      },
    );
  }

  Future<void> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    emit(const AuthLoading());
    final result = await _loginUseCase(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    final result = await _registerUseCase(email: email, password: password);
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthLoading());
    final result = await _googleSignInUseCase();
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> signInWithFacebook() async {
    emit(const AuthLoading());
    final result = await _facebookSignInUseCase();
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> signInWithMicrosoft() async {
    emit(const AuthLoading());
    final result = await _microsoftSignInUseCase();
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> resetPassword(String email) async {
    emit(const AuthLoading());
    final result = await _resetPasswordUseCase(email);
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (_) => emit(const AuthPasswordResetSent()),
    );
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    emit(const AuthLoading());
    final result = await _changePasswordUseCase(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (_) => emit(const AuthPasswordChanged()),
    );
  }

  Future<void> logout() async {
    emit(const AuthLoading());
    final result = await _logoutUseCase();
    result.fold(
      onFailure: (f) => emit(AuthError(f.message)),
      onSuccess: (_) => emit(const AuthUnauthenticated()),
    );
  }
}
