part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class SignupInitial extends AuthState {}
final class SignupLoading extends AuthState {}
final class SignupSuccess extends AuthState {}
final class SignupFailure extends AuthState {
  final String msg;
  SignupFailure(this.msg);
}

final class LoginInitial extends AuthState {}
final class LoginLoading extends AuthState {}
final class LoginSuccess extends AuthState {}
final class LoginFailure extends AuthState {
  final String msg;
  LoginFailure(this.msg);
}

final class ResetPasswordInitial extends AuthState {}
final class ResetPasswordLoading extends AuthState {}
final class ResetPasswordSuccess extends AuthState {}
final class ResetPasswordFailure extends AuthState {
  final String msg;
  ResetPasswordFailure(this.msg);
}

