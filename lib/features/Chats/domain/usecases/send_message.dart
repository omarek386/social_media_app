import '../repository/chat_repository.dart';

class SendMessageUseCase {
  final ChatRepository _repo;
  SendMessageUseCase(this._repo);
  Future<void> call({
    required String text,
    required String receiverEmail,
    required String receiverName,
    required String receiverImage,
  }) =>
      _repo.sendMessage(
        message: text,
        receiverEmail: receiverEmail,
        receiverName: receiverName,
        receiverImage: receiverImage,
      );
}
