import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iti_final_project/core/error/failures.dart';
import 'package:iti_final_project/core/utils/result.dart';
import 'package:iti_final_project/features/auth/domain/entities/user_entity.dart';
import 'package:iti_final_project/features/auth/domain/usecases/auth_usecases.dart';
import 'package:iti_final_project/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:iti_final_project/features/auth/presentation/cubit/auth_state.dart';
import 'package:mocktail/mocktail.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}

class MockRegisterUseCase extends Mock implements RegisterUseCase {}

class MockGoogleSignInUseCase extends Mock implements GoogleSignInUseCase {}

class MockFacebookSignInUseCase extends Mock implements FacebookSignInUseCase {}

class MockMicrosoftSignInUseCase extends Mock implements MicrosoftSignInUseCase {}

class MockResetPasswordUseCase extends Mock implements ResetPasswordUseCase {}

class MockChangePasswordUseCase extends Mock implements ChangePasswordUseCase {}

class MockLogoutUseCase extends Mock implements LogoutUseCase {}

class MockCheckAuthStatusUseCase extends Mock
    implements CheckAuthStatusUseCase {}

void main() {
  late AuthCubit authCubit;
  late MockLoginUseCase loginUseCase;
  late MockResetPasswordUseCase resetPasswordUseCase;
  late MockLogoutUseCase logoutUseCase;

  const testUser = UserEntity(
    uid: 'uid_123',
    email: 'test@velora.shop',
    displayName: 'Test User',
  );

  setUp(() {
    loginUseCase = MockLoginUseCase();
    resetPasswordUseCase = MockResetPasswordUseCase();
    logoutUseCase = MockLogoutUseCase();

    authCubit = AuthCubit(
      loginUseCase: loginUseCase,
      registerUseCase: MockRegisterUseCase(),
      googleSignInUseCase: MockGoogleSignInUseCase(),
      facebookSignInUseCase: MockFacebookSignInUseCase(),
      microsoftSignInUseCase: MockMicrosoftSignInUseCase(),
      resetPasswordUseCase: resetPasswordUseCase,
      changePasswordUseCase: MockChangePasswordUseCase(),
      logoutUseCase: logoutUseCase,
      checkAuthStatusUseCase: MockCheckAuthStatusUseCase(),
    );
  });

  tearDown(() => authCubit.close());

  blocTest<AuthCubit, AuthState>(
    'emits [AuthLoading, AuthAuthenticated] when login succeeds',
    build: () {
      when(
        () => loginUseCase(
          email: 'test@velora.shop',
          password: 'password123',
          rememberMe: true,
        ),
      ).thenAnswer((_) async => const Success(testUser));
      return authCubit;
    },
    act: (cubit) => cubit.login(
      email: 'test@velora.shop',
      password: 'password123',
      rememberMe: true,
    ),
    expect: () => const [AuthLoading(), AuthAuthenticated(testUser)],
  );

  blocTest<AuthCubit, AuthState>(
    'emits [AuthLoading, AuthError] when login fails',
    build: () {
      when(
        () => loginUseCase(
          email: 'test@velora.shop',
          password: 'wrong',
          rememberMe: false,
        ),
      ).thenAnswer((_) async => const Error(AuthFailure('Invalid password')));
      return authCubit;
    },
    act: (cubit) => cubit.login(
      email: 'test@velora.shop',
      password: 'wrong',
      rememberMe: false,
    ),
    expect: () => const [AuthLoading(), AuthError('Invalid password')],
  );

  blocTest<AuthCubit, AuthState>(
    'emits [AuthLoading, AuthPasswordResetSent] when resetPassword succeeds',
    build: () {
      when(
        () => resetPasswordUseCase('test@velora.shop'),
      ).thenAnswer((_) async => const Success(null));
      return authCubit;
    },
    act: (cubit) => cubit.resetPassword('test@velora.shop'),
    expect: () => const [AuthLoading(), AuthPasswordResetSent()],
  );
}
