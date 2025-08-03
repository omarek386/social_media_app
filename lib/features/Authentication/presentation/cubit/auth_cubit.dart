import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../di/auth_dependency_injection.dart';
import '../../domain/usecases/get_current_location.dart';
import '../../domain/usecases/pick_image.dart';
import '../../domain/usecases/signin_with_email_password.dart';
import '../../domain/usecases/signin_with_google.dart';
import '../../domain/usecases/signout.dart';
import '../../domain/usecases/signup_with_email_password.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final SignInWithEmailAndPasswordUseCase _signInWithEmailAndPasswordUseCase;
  final SignUpWithEmailAndPasswordUseCase _signUpWithEmailAndPasswordUseCase;
  final SignInWithGoogleUseCase _signInWithGoogleUseCase;
  final PickImageUseCase _pickImageUseCase;
  final GetCurrentLocationUseCase _getCurrentLocationUseCase;
  final SignOutUseCase _signOutUseCase;

  AuthCubit({
    SignInWithEmailAndPasswordUseCase? signInWithEmailAndPasswordUseCase,
    SignUpWithEmailAndPasswordUseCase? signUpWithEmailAndPasswordUseCase,
    SignInWithGoogleUseCase? signInWithGoogleUseCase,
    PickImageUseCase? pickImageUseCase,
    GetCurrentLocationUseCase? getCurrentLocationUseCase,
    SignOutUseCase? signOutUseCase,
  })  : _signInWithEmailAndPasswordUseCase =
            signInWithEmailAndPasswordUseCase ??
                sl<SignInWithEmailAndPasswordUseCase>(),
        _signUpWithEmailAndPasswordUseCase =
            signUpWithEmailAndPasswordUseCase ??
                sl<SignUpWithEmailAndPasswordUseCase>(),
        _signInWithGoogleUseCase =
            signInWithGoogleUseCase ?? sl<SignInWithGoogleUseCase>(),
        _pickImageUseCase = pickImageUseCase ?? sl<PickImageUseCase>(),
        _getCurrentLocationUseCase =
            getCurrentLocationUseCase ?? sl<GetCurrentLocationUseCase>(),
        _signOutUseCase = signOutUseCase ?? sl<SignOutUseCase>(),
        super(AuthInitial());

  //* Controllers and form keys
  final TextEditingController emailUP = TextEditingController();
  final TextEditingController passwordUP = TextEditingController();
  final TextEditingController nameUP = TextEditingController();
  final TextEditingController phoneUP = TextEditingController();
  final TextEditingController emailIN = TextEditingController();
  final TextEditingController passwordIN = TextEditingController();

  final GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  final GlobalKey<FormState> passwordKey = GlobalKey<FormState>();
  final GlobalKey<FormState> phoneKey = GlobalKey<FormState>();
  final GlobalKey<FormState> nameKey = GlobalKey<FormState>();
  final GlobalKey<FormState> emailKeyIN = GlobalKey<FormState>();
  final GlobalKey<FormState> passwordKeyIN = GlobalKey<FormState>();

  String? userType;
  File? image;

  //* Use case methods
  Future<void> signUp() async {
    emit(AuthSignUpLoading());

    final result = await _signUpWithEmailAndPasswordUseCase(
      SignUpParams(
        name: nameUP.text,
        phoneNumber: phoneUP.text,
        email: emailUP.text,
        password: passwordUP.text,
        userType: userType ?? '',
      ),
    );

    result.fold(
      (failure) => emit(AuthSignUpFailed(_mapFailureToMessage(failure))),
      (user) => emit(AuthSignUpSuccess()),
    );
  }

  Future<void> signIn() async {
    emit(AuthSignInLoading());

    final result = await _signInWithEmailAndPasswordUseCase(
      SignInParams(
        email: emailIN.text,
        password: passwordIN.text,
      ),
    );

    result.fold(
      (failure) => emit(AuthSignInFailed(_mapFailureToMessage(failure))),
      (_) => emit(AuthSignInSuccess()),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(AuthSignInLoading());

    final result = await _signInWithGoogleUseCase(const NoParams());

    result.fold(
      (failure) => emit(AuthSignInFailed(_mapFailureToMessage(failure))),
      (user) => emit(AuthSignInSuccess()),
    );
  }

  Future<void> pickImage() async {
    emit(AuthPickImageLoading());

    final result = await _pickImageUseCase(const NoParams());

    result.fold(
      (failure) => emit(AuthPickImageFailed(_mapFailureToMessage(failure))),
      (pickedImage) {
        image = pickedImage;
        emit(AuthPickImageSuccess());
      },
    );
  }

  Future<void> getLocation() async {
    emit(AuthLocationLoading());

    final result = await _getCurrentLocationUseCase(const NoParams());

    result.fold(
      (failure) => emit(AuthLocationFailed(_mapFailureToMessage(failure))),
      (position) => emit(AuthLocationSuccess(position)),
    );
  }

  Future<void> signOut() async {
    emit(AuthSignInLoading());

    final result = await _signOutUseCase(const NoParams());

    result.fold(
      (failure) => emit(AuthSignInFailed(_mapFailureToMessage(failure))),
      (_) => emit(AuthSignInSuccess()),
    );
  }

  //* Validation methods
  String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegExp = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );
    if (!emailRegExp.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? phoneNumberValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }
    final phoneRegExp = RegExp(r'^\d{10,15}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  //* Helper methods
  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case AuthFailure:
        return failure.message;
      case ServerFailure:
        return 'Server error occurred';
      case NetworkFailure:
        return 'Network error occurred';
      case LocationFailure:
        return failure.message;
      case ImageFailure:
        return failure.message;
      case ValidationFailure:
        return failure.message;
      default:
        return 'Unexpected error occurred';
    }
  }

  @override
  Future<void> close() {
    emailUP.dispose();
    passwordUP.dispose();
    nameUP.dispose();
    phoneUP.dispose();
    emailIN.dispose();
    passwordIN.dispose();
    return super.close();
  }
}
