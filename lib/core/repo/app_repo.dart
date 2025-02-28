import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import '../../../core/services/Locatoin/geolocation.dart';

import 'package:firebase_auth/firebase_auth.dart';

import '../../features/Authentication/data/user_model.dart';
import '../../features/Profile/data/profile_model.dart';

class AppRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Future<String> getDocId() async {
    try {
      QuerySnapshot<Map<String, dynamic>> userSnapshot =
          await _firestore.collection('users').get();
      for (var doc in userSnapshot.docs) {
        if (doc.data()['email'] == FirebaseAuth.instance.currentUser!.email) {
          return doc.id;
        }
      }
      throw Exception('User not found');
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<ProfileModel> getUserData() async {
    try {
      String? docId = await getDocId();
      DocumentSnapshot<Map<String, dynamic>> userSnapshot =
          await _firestore.collection('users').doc(docId).get();
      UserModel user = UserModel.fromMap(userSnapshot.data()!);
      String address =
          await Geolocation.getCountryAndCity(user.latitude, user.longitude);
      CacheHelper.saveData(key: addressKey, value: address);
      CacheHelper.saveData(key: imageUrlKey, value: user.profileImage);
      CacheHelper.saveData(key: phoneKey, value: user.phoneNumber);
      CacheHelper.saveData(key: emailKey, value: user.email);
      CacheHelper.saveData(key: nameKey, value: user.name);
      CacheHelper.saveData(key: roleKey, value: user.userType);

      return ProfileModel(
        name: user.name,
        email: user.email,
        phone: user.phoneNumber,
        address: address,
        imageUrl: user.profileImage,
      );
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
