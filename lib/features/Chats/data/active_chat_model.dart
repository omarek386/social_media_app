import '../../Authentication/data/user_model.dart';
import '../domain/entities/active_chat.dart';

class ActiveChatModel {
  final UserModel user;
  final String lastMessage;
  final DateTime? time;

  ActiveChatModel({
    required this.lastMessage,
    required this.time,
    required this.user,
  });

  ActiveChat toEntity() => ActiveChat(
        user: user,
        lastMessage: lastMessage,
        time: time,
      );
}
