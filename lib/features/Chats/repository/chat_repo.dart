import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import 'package:easy_learn/features/Authentication/data/user_model.dart';
import 'package:easy_learn/features/Chats/data/message_model.dart';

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

  Future<void> sendMessage(
      {required String message,
      required String receiverEmail,
      required String receiverName,
      required String receiverImage}) async {
    MessageModel messageModel = MessageModel(
      message: message,
      receiverEmail: receiverEmail,
      receiverName: receiverName,
      receiverImage: receiverImage,
      senderEmail: CacheHelper.getData(key: emailKey),
      senderName: CacheHelper.getData(key: nameKey),
      senderImage: CacheHelper.getData(key: imageUrlKey),
      timestamp: DateTime.now(),
    );
    await FirebaseFirestore.instance
        .collection('chats')
        .add(messageModel.toJson());
  }
}
