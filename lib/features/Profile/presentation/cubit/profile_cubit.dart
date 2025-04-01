import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/repo/app_repo.dart';
import '../../data/profile_model.dart';
import '../../repository/profile_repo.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  final AppRepo _profileRepo = AppRepo();
  getProfileData() async {
    emit(ProfileLoading());
    try {
      ProfileModel profileModel = await _profileRepo.getUserData();
      emit(ProfileLoaded(profileModel));
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> signOut() async {
    emit(ProfileSignOutLoading());
    try {
      await _profileRepo.signOut();
      emit(ProfileSignOutLoaded());
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  TextEditingController passwordUP = TextEditingController();
  TextEditingController oldPasswordUP = TextEditingController();
  TextEditingController nameUP = TextEditingController();
  TextEditingController phoneUP = TextEditingController();
  String? userType;
  GlobalKey<FormState> emailKey = GlobalKey<FormState>();
  GlobalKey<FormState> passwordKey = GlobalKey<FormState>();
  GlobalKey<FormState> phoneKey = GlobalKey<FormState>();
  GlobalKey<FormState> nameKey = GlobalKey<FormState>();
  GlobalKey<FormState> oldPasswordkey = GlobalKey<FormState>();

  //*Update profile Data
  Future<void> updateProfileData() async {
    emit(ProfileUpdateLoading());

    final response = await ProfileRepo().updaterUserData(
        oldPassword: oldPasswordUP.text,
        name: nameUP.text,
        password: passwordUP.text,
        phoneNumber: phoneUP.text,
        image: image,
        userType: userType!);

    response.fold(
      (user) {
        emit(ProfileUpdateSuccess());
      },
      (message) {
        log(message.toString());
        // throw Exception(message);
        emit(ProfileUpdateFailed(message));
      },
    );
  }

  //* pick image

  File? image;

  Future<void> pickImage() async {
    emit(AuthPickImageLoading());

    await ProfileRepo().imagePick().then(
      (value) {
        value.fold(
          (image) {
            this.image = image;
            emit(ProfileImagePicked(image));
          },
          (message) {
            emit(ProfileImageUploadFailed(message));
          },
        );
      },
    );
  }

  //* validators

  String? nameValidator(value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  String? passwordValidator(value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  String? emailValidator(value) {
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

  String? phoneNumberValidator(value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }
    final phoneRegExp = RegExp(r'^\d{10,15}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }
}
