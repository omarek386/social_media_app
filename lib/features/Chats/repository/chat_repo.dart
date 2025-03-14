import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import 'package:easy_learn/features/Authentication/data/user_model.dart';

class ChatRepository {
  Future<List<UserModel>> getAllUsers() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('users')
        .where(emailKey, isNotEqualTo: CacheHelper.getData(key: emailKey))
        .get();
    return snapshot.docs
        .map((doc) => UserModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList();
  }
}
