import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:easy_learn/features/Authentication/data/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

class AuthRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  // final User? user = FirebaseAuth.instance.currentUser;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Future<void> signInWithEmailAndPassword(String email, String password) async {
  //   try {
  //     await _firebaseAuth.signInWithEmailAndPassword(
  //       email: email,
  //       password: password,
  //     );
  //   } on FirebaseAuthException catch (e) {
  //     log(e.toString());
  //   } catch (e) {
  //     log(e.toString());
  //   }
  // }

  //* sign up with email and password ///////////////////////

  Future<Either<UserModel, String>> signUpWithEmailAndPassword({
    required String name,
    required String phoneNumber,
    required String email,
    required String password,
    required String userType,
    required String profileImage,
  }) async {
    try {
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      UserModel user = UserModel(
        email: email,
        password: password,
        name: name,
        phoneNumber: phoneNumber,
        userType: userType,
        profileImage: profileImage,
      );
      await _firestore.collection('users').add(user.toMap());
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

  imagePick() async {
    XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);

    return image;
  }

  // Future<void> signOut() async {
  //   // Sign out
  // }
}
