import '../entities/comment.dart';
import '../repository/post_repository.dart';

class WatchCommentsUseCase {
  final PostRepository _repo;
  WatchCommentsUseCase(this._repo);
  Stream<List<Comment>> call(String postId) => _repo.watchComments(postId);
}
