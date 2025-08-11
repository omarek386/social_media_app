import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../Authentication/data/user_model.dart';
import '../message_model.dart';
import '../active_chat_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<UserModel>> getAllUsers();
  Future<void> sendMessage({
    required String message,
    required String receiverEmail,
    required String receiverName,
    required String receiverImage,
  });
  Stream<List<MessageModel>> watchMessages(String partnerEmail);
  Stream<List<ActiveChatModel>> watchActiveChats();
  Future<UserModel> getPartnerData(String email);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final CollectionReference<Map<String, dynamic>> _chatCollection =
      FirebaseFirestore.instance.collection('chats');

  @override
  Future<List<UserModel>> getAllUsers() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .where(emailKey, isNotEqualTo: CacheHelper.getData(key: emailKey))
        .get();
    return snapshot.docs.map((doc) => UserModel.fromMap(doc.data())).toList();
  }

  @override
  Future<void> sendMessage({
    required String message,
    required String receiverEmail,
    required String receiverName,
    required String receiverImage,
  }) async {
    final model = MessageModel(
      message: message,
      receiverEmail: receiverEmail,
      receiverName: receiverName,
      receiverImage: receiverImage,
      senderEmail: CacheHelper.getData(key: emailKey),
      senderName: CacheHelper.getData(key: nameKey),
      senderImage: CacheHelper.getData(key: imageUrlKey),
      timestamp: DateTime.now(),
    );
    await _chatCollection.add(model.toJson());
  }

  @override
  Stream<List<MessageModel>> watchMessages(String partnerEmail) {
    return _chatCollection
        .where(Filter.or(
          Filter.and(
              Filter('senderEmail', isEqualTo: partnerEmail),
              Filter('receiverEmail',
                  isEqualTo: CacheHelper.getData(key: emailKey))),
          Filter.and(
            Filter('receiverEmail', isEqualTo: partnerEmail),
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

  @override
  Stream<List<ActiveChatModel>> watchActiveChats() async* {
    await for (var snapshot in _chatCollection.snapshots()) {
      final messages = snapshot.docs
          .map((doc) => MessageModel.fromJson(doc.data()))
          .where((m) =>
              m.senderEmail == CacheHelper.getData(key: emailKey) ||
              m.receiverEmail == CacheHelper.getData(key: emailKey))
          .toList();

      final Map<String, MessageModel> lastMessages = {};
      for (var m in messages) {
        final partner = m.senderEmail == CacheHelper.getData(key: emailKey)
            ? m.receiverEmail
            : m.senderEmail;
        if (!lastMessages.containsKey(partner) ||
            m.timestamp.isAfter(lastMessages[partner]!.timestamp)) {
          lastMessages[partner] = m;
        }
      }

      final List<ActiveChatModel> result = [];
      for (var entry in lastMessages.entries) {
        final user = await getPartnerData(entry.key);
        result.add(ActiveChatModel(
          user: user,
          lastMessage: entry.value.message,
          time: entry.value.timestamp,
        ));
      }
      result.sort((a, b) => b.time!.compareTo(a.time!));
      yield result;
    }
  }

  @override
  Future<UserModel> getPartnerData(String email) async {
    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .where(emailKey, isEqualTo: email)
        .get();
    return UserModel.fromMap(snapshot.docs.first.data());
  }
}
