import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String name,
    required String phoneNumber,
    required String email,
    required String password,
    required String userType,
  });

  Future<Either<Failure, UserEntity>> signInWithGoogle();

  Future<Either<Failure, File?>> pickImage();

  Future<Either<Failure, String>> uploadImage(File image);

  Future<Either<Failure, void>> updateUserProfileImage({
    required String email,
    required String imageUrl,
  });

  Future<Either<Failure, Position>> getCurrentLocation();

  Future<Either<Failure, void>> signOut();

  Future<Either<Failure, bool>> checkIfEmailExists(String email);

  Future<Either<Failure, void>> cacheUserData(String email);
}
