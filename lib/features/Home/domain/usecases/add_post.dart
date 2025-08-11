import '../repository/post_repository.dart';

class AddPostUseCase {
  final PostRepository _repo;
  AddPostUseCase(this._repo);
  Future<void> call(String content) => _repo.addPost(content);
}
