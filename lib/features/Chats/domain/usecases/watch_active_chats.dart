import '../entities/active_chat.dart';
import '../repository/chat_repository.dart';

class WatchActiveChatsUseCase {
  final ChatRepository _repo;
  WatchActiveChatsUseCase(this._repo);
  Stream<List<ActiveChat>> call() => _repo.watchActiveChats();
}
