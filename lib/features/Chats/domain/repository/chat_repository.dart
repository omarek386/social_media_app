import '../../../Authentication/data/user_model.dart';
import '../entities/message.dart';
import '../entities/active_chat.dart';

abstract class ChatRepository {
  Future<List<UserModel>> getAllUsers();
  Future<void> sendMessage({
    required String message,
    required String receiverEmail,
    required String receiverName,
    required String receiverImage,
  });
  Stream<List<Message>> watchMessages(String partnerEmail);
  Stream<List<ActiveChat>> watchActiveChats();
}
