import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easy_learn/features/Authentication/data/user_model.dart';
import 'package:easy_learn/features/Authentication/repository/auth_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  AuthRepo authRepo = AuthRepo();

  //* Sign Up

  TextEditingController emailUP = TextEditingController();
  TextEditingController passwordUP = TextEditingController();
  TextEditingController nameUP = TextEditingController();
  TextEditingController phoneUP = TextEditingController();
  String? userType;
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> passwordKey = GlobalKey<FormState>();
  GlobalKey<FormState> phoneKey = GlobalKey<FormState>();
  GlobalKey<FormState> nameKey = GlobalKey<FormState>();

  Future<void> signUp() async {
    emit(AuthSignUpLoading());
    Either<UserModel, String> response =
        await authRepo.signUpWithEmailAndPassword(
      name: nameUP.text,
      phoneNumber: phoneUP.text,
      email: emailUP.text,
      password: passwordUP.text,
      userType: userType ?? '',
    );
    response.fold(
      (user) {
        emit(AuthSignUpSuccess());
      },
      (message) {
        emit(AuthSignUpFailed(message));
      },
    );
  }

  //* pick image

  File? image;

  Future<void> pickImage() async {
    emit(AuthPickImageLoading());

    await authRepo.imagePick().then(
      (value) {
        value.fold(
          (image) {
            this.image = image;
            emit(AuthPickImageSuccess());
          },
          (message) {
            emit(AuthPickImageFailed(message));
          },
        );
      },
    );
  }

//* Sign In

  TextEditingController emailIN = TextEditingController();
  TextEditingController passwordIN = TextEditingController();
  GlobalKey<FormState> emailKeyIN = GlobalKey<FormState>();
  GlobalKey<FormState> passwordKeyIN = GlobalKey<FormState>();

  Future<void> signIn() async {
    emit(AuthSignInLoading());

    Either<void, String> response = await authRepo.signInWithEmailAndPassword(
      emailIN.text,
      passwordIN.text,
    );
    response.fold(
      (user) {
        emit(AuthSignInSuccess());
      },
      (message) {
        emit(AuthSignInFailed(message));
      },
    );
  }

  //* location

  Future<void> getLocation() async {
    emit(AuthLocationLoading());
    await authRepo.getLocation().then(
      (value) {
        value.fold(
          (position) {
            emit(AuthLocationSuccess(position));
            return position;
          },
          (message) {
            emit(AuthLocationFailed(message));
          },
        );
      },
    );
  }
}
