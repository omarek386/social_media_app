part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

final class ProfileLoading extends ProfileState {}

final class ProfileLoaded extends ProfileState {
  final ProfileModel profileModel;

  ProfileLoaded(this.profileModel);
}

final class ProfileError extends ProfileState {
  final String message;

  ProfileError(this.message);
}

final class ProfileSignOutLoading extends ProfileState {}

final class ProfileSignOutLoaded extends ProfileState {}

final class ProfileUpdateSuccess extends ProfileState {}

final class ProfileUpdateFailed extends ProfileState {
  final String message;

  ProfileUpdateFailed(this.message);
}

final class ProfileUpdateLoading extends ProfileState {}

final class ProfileImagePicked extends ProfileState {
  final File? image;

  ProfileImagePicked(this.image);
}

final class AuthPickImageLoading extends ProfileState {}

final class ProfileImageUploaded extends ProfileState {}

final class ProfileImageUploadFailed extends ProfileState {
  final String message;

  ProfileImageUploadFailed(this.message);
}
