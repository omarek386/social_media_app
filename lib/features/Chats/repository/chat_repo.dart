import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import 'package:easy_learn/features/Authentication/data/user_model.dart';
import 'package:easy_learn/features/Chats/data/message_model.dart';

class ChatRepository {
  final _firestore = FirebaseFirestore.instance.collection('chats');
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
    await _firestore.add(messageModel.toJson());
  }

  Stream<List<MessageModel>> getMessages(
      {required String receiverEmail}) async* {
    yield* _firestore
        .where(Filter.or(
          Filter.and(
              Filter('senderEmail', isEqualTo: receiverEmail),
              Filter('receiverEmail',
                  isEqualTo: CacheHelper.getData(key: emailKey))),
          Filter.and(
            Filter('receiverEmail', isEqualTo: receiverEmail),
            Filter(
              'senderEmail',
              isEqualTo: CacheHelper.getData(key: emailKey),
            ),
          ),
        ))
        .snapshots()
        .map((event) =>
            event.docs.map((doc) => MessageModel.fromJson(doc.data())).toList()
              ..sort((a, b) => a.timestamp.compareTo(b.timestamp)));
  }
}
