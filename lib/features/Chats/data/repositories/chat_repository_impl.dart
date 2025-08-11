import '../../../Authentication/data/user_model.dart';
import '../../domain/entities/message.dart';
import '../../domain/entities/active_chat.dart';
import '../../domain/repository/chat_repository.dart';
import '../datasources/chat_remote_data_source.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remote;
  ChatRepositoryImpl(this.remote);

  @override
  Future<List<UserModel>> getAllUsers() => remote.getAllUsers();

  @override
  Future<void> sendMessage({
    required String message,
    required String receiverEmail,
    required String receiverName,
    required String receiverImage,
  }) =>
      remote.sendMessage(
        message: message,
        receiverEmail: receiverEmail,
        receiverName: receiverName,
        receiverImage: receiverImage,
      );

  @override
  Stream<List<Message>> watchMessages(String partnerEmail) =>
      remote.watchMessages(partnerEmail).map(
            (list) => list.map((m) => m.toEntity()).toList(),
          );

  @override
  Stream<List<ActiveChat>> watchActiveChats() => remote.watchActiveChats().map(
        (list) => list.map((c) => c.toEntity()).toList(),
      );
}
