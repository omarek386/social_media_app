import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/repo/app_repo.dart';
import '../../../core/services/Locatoin/geolocation.dart';
import '../data/user_model.dart';

class AuthRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  // final User? user = FirebaseAuth.instance.currentUser;
  final CollectionReference<Map<String, dynamic>> users =
      FirebaseFirestore.instance.collection('users');

  Future<Either<void, String>> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      await AppRepo().getUserData();
      return left(null);
    } on FirebaseAuthException catch (e) {
      log(e.toString());
      return right(e.message!);
    } catch (e) {
      log(e.toString());
      return right(e.toString());
    }
  }

  //* sign up with email and password ///////////////////////

  Future<Either<UserModel, String>> signUpWithEmailAndPassword({
    required String name,
    required String phoneNumber,
    required String email,
    required String password,
    required String userType,
  }) async {
    try {
      Position position = await Geolocation.getCurrentPosition();
      String address = await Geolocation.getFullAddress(position);
      await uploadImage();
      getDownloadUrl();
      UserModel user = UserModel(
        email: email,
        password: password,
        name: name,
        phoneNumber: phoneNumber,
        userType: userType,
        profileImage: imageUrl ?? '',
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
      );
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await users.add(user.toMap()); //* add user to firestore
      await _firebaseAuth.currentUser!.sendEmailVerification();

      return left(user);
    } on FirebaseAuthException catch (e) {
      log(e.toString());
      return right(e.message!);
    } catch (e) {
      log(e.toString());

      return right(e.toString());
    }
  }

  Future<bool> checkIfEmailExists(String email) async {
    try {
      final QuerySnapshot<Map<String, dynamic>> snapshot = await users
          .where('email', isEqualTo: email)
          .get(); //* check if email exists in firestore
      if (snapshot.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log(e.toString());
      return false;
    }
  }

  Future<Either<UserModel, String>> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        return right('Google sign-in aborted');
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await _firebaseAuth.signInWithCredential(credential);
      Position position = await Geolocation.getCurrentPosition();
      String address = await Geolocation.getFullAddress(position);
      UserModel user = UserModel(
        email: googleUser.email,
        password: '',
        name: googleUser.displayName ?? '',
        phoneNumber: '',
        userType: 'student',
        profileImage: googleUser.photoUrl ?? '',
        latitude: position.latitude,
        longitude: position.longitude,
        address: address,
      );

      if (await checkIfEmailExists(googleUser.email)) {
        log('Email already exists in Firestore');
        users.doc(await AppRepo().getDocId()).update({
          'latitude': position.latitude,
          'longitude': position.longitude,
          'address': address,
          'linkedWithGoogle': true,
        }); //* update user location in firestore
        await AppRepo().getUserData();
      } else {
        await users.add(user.toMap()); //* add user to firestore
        await _firebaseAuth.currentUser!.sendEmailVerification();
      }

      return left(user);
    } on FirebaseAuthException catch (e) {
      log(e.toString());
      return right(e.message!);
    } catch (e) {
      log(e.toString());

      return right(e.toString());
    }
  }

  //* image upload /////////////////////////////////////////

  File? profileImage;

  Future<Either<File?, String>> imagePick() async {
    try {
      XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image != null) {
        profileImage = File(image.path);
      }

      return left(profileImage);
    } on Exception catch (e) {
      return right(e.toString());
    }
  }

  SupabaseClient supabaseClient = Supabase.instance.client;
  String? path;

  Future<void> uploadImage() async {
    if (profileImage != null) {
      try {
        path = basename(profileImage!.path);
        await supabaseClient.storage
            .from('Easy_learn')
            .upload(path!, profileImage!);
      } catch (e) {
        log(e.toString());
      }
    }
  }

  String? imageUrl;

  getDownloadUrl() {
    try {
      imageUrl = supabaseClient.storage.from('Easy_learn').getPublicUrl(path!);
    } catch (e) {
      log(e.toString());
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

  // Future<void> signOut() async {
  //   // Sign out
  // }
}
