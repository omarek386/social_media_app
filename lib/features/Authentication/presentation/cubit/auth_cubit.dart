import 'package:dartz/dartz.dart';
import 'package:easy_learn/features/Authentication/data/user_model.dart';
import 'package:easy_learn/features/Authentication/repository/auth_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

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

  signUp() async {
    emit(AuthSignUpLoading());
    AuthRepo authRepo = AuthRepo();
    Either<UserModel, String> response =
        await authRepo.signUpWithEmailAndPassword(
      name: nameUP.text,
      phoneNumber: phoneUP.text,
      email: emailUP.text,
      password: passwordUP.text,
      userType: userType ?? '',
      profileImage: '',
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
}
