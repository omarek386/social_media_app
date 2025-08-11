import '../entities/post.dart';
import '../repository/post_repository.dart';

class WatchPostsUseCase {
  final PostRepository _repo;
  WatchPostsUseCase(this._repo);
  Stream<List<Post>> call() => _repo.watchPosts();
}
