import '../../../Authentication/data/user_model.dart';

class ActiveChat {
  final UserModel user;
  final String lastMessage;
  final DateTime? time;

  const ActiveChat({
    required this.user,
    required this.lastMessage,
    required this.time,
  });
}
