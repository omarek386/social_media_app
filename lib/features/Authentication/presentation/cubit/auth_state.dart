part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

//* Sign Up

final class AuthSignUpLoading extends AuthState {}

final class AuthSignUpSuccess extends AuthState {}

final class AuthSignUpFailed extends AuthState {
  final String message;

  AuthSignUpFailed(this.message);
}

//* Sign In
