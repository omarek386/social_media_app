import '../../data/profile_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repository/profile_repo.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  final ProfileRepo _profileRepo = ProfileRepo();
  getProfileData() async {
    emit(ProfileLoading());
    try {
      ProfileModel profileModel = await _profileRepo.getUserData();
      emit(ProfileLoaded(profileModel));
    } catch (e) {
      emit(ProfileError(e.toString()));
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
}
