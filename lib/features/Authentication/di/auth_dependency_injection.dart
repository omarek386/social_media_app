import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/datasources/auth_remote_data_source.dart';
import '../data/datasources/cache_data_source.dart';
import '../data/datasources/image_data_source.dart';
import '../data/datasources/location_data_source.dart';
import '../data/datasources/storage_data_source.dart';
import '../data/datasources/user_remote_data_source.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecases/cache_user_data.dart';
import '../domain/usecases/get_current_location.dart';
import '../domain/usecases/pick_and_upload_image.dart';
import '../domain/usecases/pick_image.dart';
import '../domain/usecases/signin_with_email_password.dart';
import '../domain/usecases/signin_with_google.dart';
import '../domain/usecases/signout.dart';
import '../domain/usecases/signup_with_email_password.dart';
import '../domain/usecases/update_user_profile_image.dart';
import '../domain/usecases/upload_image.dart';

/// Service locator instance
final GetIt sl = GetIt.instance;

/// Initialize all authentication dependencies
Future<void> initAuthDependencies() async {
  // External dependencies
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn());
  sl.registerLazySingleton<ImagePicker>(() => ImagePicker());
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton<CollectionReference<Map<String, dynamic>>>(
    () => FirebaseFirestore.instance.collection('users'),
  );

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: sl<FirebaseAuth>(),
      googleSignIn: sl<GoogleSignIn>(),
    ),
  );

  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(
      usersCollection: sl<CollectionReference<Map<String, dynamic>>>(),
    ),
  );

  sl.registerLazySingleton<ImageDataSource>(
    () => ImageDataSourceImpl(
      imagePicker: sl<ImagePicker>(),
    ),
  );

  sl.registerLazySingleton<LocationDataSource>(
    () => LocationDataSourceImpl(),
  );

  sl.registerLazySingleton<StorageDataSource>(
    () => StorageDataSourceImpl(
      supabaseClient: sl<SupabaseClient>(),
    ),
  );

  sl.registerLazySingleton<CacheDataSource>(
    () => CacheDataSourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDataSource: sl<AuthRemoteDataSource>(),
      userRemoteDataSource: sl<UserRemoteDataSource>(),
      imageDataSource: sl<ImageDataSource>(),
      locationDataSource: sl<LocationDataSource>(),
      storageDataSource: sl<StorageDataSource>(),
      cacheDataSource: sl<CacheDataSource>(),
    ),
  );

  // Use cases
  sl.registerLazySingleton<SignInWithEmailAndPasswordUseCase>(
    () => SignInWithEmailAndPasswordUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<SignUpWithEmailAndPasswordUseCase>(
    () => SignUpWithEmailAndPasswordUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<SignInWithGoogleUseCase>(
    () => SignInWithGoogleUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<PickImageUseCase>(
    () => PickImageUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<GetCurrentLocationUseCase>(
    () => GetCurrentLocationUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<SignOutUseCase>(
    () => SignOutUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<UploadImageUseCase>(
    () => UploadImageUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<UpdateUserProfileImageUseCase>(
    () => UpdateUserProfileImageUseCase(sl<AuthRepository>()),
  );

  sl.registerLazySingleton<PickAndUploadImageUseCase>(
    () => PickAndUploadImageUseCase(
      pickImageUseCase: sl<PickImageUseCase>(),
      uploadImageUseCase: sl<UploadImageUseCase>(),
      updateUserProfileImageUseCase: sl<UpdateUserProfileImageUseCase>(),
    ),
  );

  sl.registerLazySingleton<CacheUserDataUseCase>(
    () => CacheUserDataUseCase(sl<AuthRepository>()),
  );
}
