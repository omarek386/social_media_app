import '../repository/post_repository.dart';

class AddCommentUseCase {
  final PostRepository _repo;
  AddCommentUseCase(this._repo);
  Future<void> call(String postId, String text) =>
      _repo.addComment(postId: postId, commentText: text);
}
