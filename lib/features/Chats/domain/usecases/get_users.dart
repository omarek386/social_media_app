import '../../../Authentication/data/user_model.dart';
import '../repository/chat_repository.dart';

class GetChatUsersUseCase {
  final ChatRepository _repo;
  GetChatUsersUseCase(this._repo);
  Future<List<UserModel>> call() => _repo.getAllUsers();
}
