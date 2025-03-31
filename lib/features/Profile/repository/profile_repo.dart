import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:easy_learn/core/repo/app_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/cach_keys.dart';
import '../../../core/services/Locatoin/geolocation.dart';
import '../../../core/services/database/cache_helper.dart';
import '../../Authentication/data/user_model.dart';

class ProfileRepo {
  // * Update Profile Data
  Future<void> updateProfileData(UserModel userModel) async {
    try {
      String userId = await getUserDocId();
      await _firebaseStoreUsers.doc(userId).update(userModel.toMap());
      await AppRepo().getUserData();
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // * Get User ID
  final CollectionReference<Map<String, dynamic>> _firebaseStoreUsers =
      FirebaseFirestore.instance.collection('users');

  Future<String> getUserDocId() async {
    return _firebaseStoreUsers
        .where('email', isEqualTo: CacheHelper.getData(key: emailKey))
        .get()
        .then((value) => value.docs.first.id);
  }

  Future<Either<UserModel, String>> updaterUserData({
    required String name,
    required String phoneNumber,
    // required String email,
    required String password,
    required String oldPassword,
    required String userType,
    required File? image,
  }) async {
    try {
      Position position = await Geolocation.getCurrentPosition();
      String address = await Geolocation.getFullAddress(position);
      await uploadImage(image);
      await getDownloadUrl();
      UserModel user = UserModel(
        password: password,
        name: name,
        phoneNumber: phoneNumber,
        userType: userType,
        profileImage: imageUrl ?? '',
        latitude: position.latitude,
        longitude: position.longitude,
        email: CacheHelper.getData(key: emailKey),
        address: address,
      );
      await FirebaseAuth.instance.currentUser!.updateDisplayName(name);
      await FirebaseAuth.instance.currentUser!.updatePhotoURL(imageUrl);
      await FirebaseAuth.instance.currentUser!.reauthenticateWithCredential(
        EmailAuthProvider.credential(
          email: CacheHelper.getData(key: emailKey),
          password: oldPassword,
        ),
      );
      await FirebaseAuth.instance.currentUser!.updatePassword(password);
      await updateProfileData(user);
      return left(user);
    } on FirebaseAuthException catch (_) {
      return right('please check your  password');
    } on FirebaseAuth catch (e) {
      return right(e.toString());
    }
  }

  //* image upload /////////////////////////////////////////

  Future<Either<File?, String>> imagePick() async {
    try {
      XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image != null) {
        File profileImage = File(image.path);
        return left(profileImage);
      }

      return left(null);
    } on Exception catch (e) {
      return right(e.toString());
    }
  }

  SupabaseClient supabaseClient = Supabase.instance.client;
  String? path;

  Future<void> uploadImage(File? profileImage) async {
    if (profileImage != null) {
      try {
        path = basename(profileImage.path);
        await supabaseClient.storage
            .from('Easy_learn')
            .upload(path!, profileImage);
      } catch (e) {
        Exception(e.toString());
      }
    }
  }

  String? imageUrl;

  getDownloadUrl() {
    try {
      imageUrl = supabaseClient.storage.from('Easy_learn').getPublicUrl(path!);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  //* location /////////////////////////////////////////////

  Future<Either<Position, String>> getLocation() async {
    try {
      Position position = await Geolocation.getCurrentPosition();
      return Left(position);
    } catch (e) {
      log(e.toString());
      return right(e.toString());
    }
  }
}
