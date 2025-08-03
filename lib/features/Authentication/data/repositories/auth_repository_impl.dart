import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../datasources/cache_data_source.dart';
import '../datasources/image_data_source.dart';
import '../datasources/location_data_source.dart';
import '../datasources/storage_data_source.dart';
import '../datasources/user_remote_data_source.dart';
import '../user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  final UserRemoteDataSource userRemoteDataSource;
  final ImageDataSource imageDataSource;
  final LocationDataSource locationDataSource;
  final StorageDataSource storageDataSource;
  final CacheDataSource cacheDataSource;

  AuthRepositoryImpl({
    required this.authRemoteDataSource,
    required this.userRemoteDataSource,
    required this.imageDataSource,
    required this.locationDataSource,
    required this.storageDataSource,
    required this.cacheDataSource,
  });

  @override
  Future<Either<Failure, void>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await authRemoteDataSource.signInWithEmailAndPassword(email, password);

      // Cache user data after successful sign in
      final user = await userRemoteDataSource.getUser(email);
      await cacheDataSource.cacheUserData(user);

      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Authentication failed'));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String name,
    required String phoneNumber,
    required String email,
    required String password,
    required String userType,
  }) async {
    try {
      // Get user location
      final position = await locationDataSource.getCurrentPosition();
      final address = await locationDataSource.getFullAddress(position);

      // Create user account
      await authRemoteDataSource.signUpWithEmailAndPassword(email, password);

      // Send email verification
      await authRemoteDataSource.sendEmailVerification();

      // Create user model with empty profile image initially
      // Profile image will be updated later when user selects and uploads an image
      final user = UserModel(
        name: name,
        phoneNumber: phoneNumber,
        email: email,
        password: password,
        userType: userType,
        profileImage:
            '', // Empty initially - will be updated via updateUserProfileImage
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
      );

      // Save user to database
      await userRemoteDataSource.saveUser(user);

      return Right(user);
    } on FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Sign up failed'));
    } on LocationServiceDisabledException {
      return const Left(LocationFailure('Location services are disabled'));
    } on PermissionDeniedException {
      return const Left(LocationFailure('Location permission denied'));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      final userCredential = await authRemoteDataSource.signInWithGoogle();
      final firebaseUser = userCredential.user!;

      // Get location
      final position = await locationDataSource.getCurrentPosition();
      final address = await locationDataSource.getFullAddress(position);

      final user = UserModel(
        email: firebaseUser.email!,
        password: '',
        name: firebaseUser.displayName ?? '',
        phoneNumber: '',
        userType: 'student',
        profileImage: firebaseUser.photoURL ?? '',
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
      );

      // Check if user exists, if not create new user
      if (!await userRemoteDataSource.checkIfEmailExists(firebaseUser.email!)) {
        await userRemoteDataSource.saveUser(user);
      }

      // Cache user data after successful sign in
      final userData = await userRemoteDataSource.getUser(firebaseUser.email!);
      await cacheDataSource.cacheUserData(userData);

      return Right(user);
    } on FirebaseAuthException catch (e) {
      return Left(AuthFailure(e.message ?? 'Google sign-in failed'));
    } on LocationServiceDisabledException {
      return const Left(LocationFailure('Location services are disabled'));
    } on PermissionDeniedException {
      return const Left(LocationFailure('Location permission denied'));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, File?>> pickImage() async {
    try {
      final image = await imageDataSource.pickImage();
      return Right(image);
    } catch (e) {
      return Left(ImageFailure('Failed to pick image: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> uploadImage(File image) async {
    try {
      final imageUrl = await storageDataSource.uploadImage(image);
      return Right(imageUrl);
    } catch (e) {
      return Left(ImageFailure('Failed to upload image: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateUserProfileImage({
    required String email,
    required String imageUrl,
  }) async {
    try {
      // Get current user data
      final currentUser = await userRemoteDataSource.getUser(email);

      // Create updated user model with new profile image
      final updatedUser = UserModel(
        name: currentUser.name,
        phoneNumber: currentUser.phoneNumber,
        email: currentUser.email,
        password: currentUser.password,
        userType: currentUser.userType,
        profileImage: imageUrl, // Update with new image URL
        latitude: currentUser.latitude,
        longitude: currentUser.longitude,
        address: currentUser.address,
      );

      // Get user document ID and update
      final userId = await userRemoteDataSource.getUserDocumentId(email);
      await userRemoteDataSource.updateUser(userId, updatedUser);

      return const Right(null);
    } catch (e) {
      return Left(
          ServerFailure('Failed to update profile image: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Position>> getCurrentLocation() async {
    try {
      final position = await locationDataSource.getCurrentPosition();
      return Right(position);
    } on LocationServiceDisabledException {
      return const Left(LocationFailure('Location services are disabled'));
    } on PermissionDeniedException {
      return const Left(LocationFailure('Location permission denied'));
    } catch (e) {
      return Left(LocationFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await authRemoteDataSource.signOut();
      await cacheDataSource.clearUserCache();
      return const Right(null);
    } catch (e) {
      return Left(AuthFailure('Failed to sign out: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, bool>> checkIfEmailExists(String email) async {
    try {
      final exists = await userRemoteDataSource.checkIfEmailExists(email);
      return Right(exists);
    } catch (e) {
      return Left(ServerFailure('Failed to check email: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> cacheUserData(String email) async {
    try {
      final user = await userRemoteDataSource.getUser(email);
      await cacheDataSource.cacheUserData(user);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to cache user data: ${e.toString()}'));
    }
  }
}
