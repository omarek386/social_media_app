import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/services/Locatoin/geolocation.dart';
import '../../Authentication/data/user_model.dart';
import '../data/profile_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileRepo {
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
