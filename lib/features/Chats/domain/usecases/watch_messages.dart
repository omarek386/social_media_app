import '../entities/message.dart';
import '../repository/chat_repository.dart';

class WatchMessagesUseCase {
  final ChatRepository _repo;
  WatchMessagesUseCase(this._repo);
  Stream<List<Message>> call(String partnerEmail) =>
      _repo.watchMessages(partnerEmail);
}
