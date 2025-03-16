import 'package:easy_learn/features/Authentication/data/user_model.dart';

class ActiveChatModel {
  final UserModel user;
  final String lastMessage;
  final DateTime? time;

  ActiveChatModel({
    required this.lastMessage,
    required this.time,
    required this.user,
  });
}
