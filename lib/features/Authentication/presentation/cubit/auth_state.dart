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

//* pick image

final class AuthPickImageLoading extends AuthState {}

final class AuthPickImageSuccess extends AuthState {}

final class AuthPickImageFailed extends AuthState {
  final String message;

  AuthPickImageFailed(this.message);
}

//* Sign In

final class AuthSignInLoading extends AuthState {}

final class AuthSignInSuccess extends AuthState {}

final class AuthSignInFailed extends AuthState {
  final String message;

  AuthSignInFailed(this.message);
}
