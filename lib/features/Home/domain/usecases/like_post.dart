import '../repository/post_repository.dart';

class LikePostUseCase {
  final PostRepository _repo;
  LikePostUseCase(this._repo);
  Future<void> call(String postId, int likes) =>
      _repo.likePost(postId: postId, likes: likes);
}

class UnlikePostUseCase {
  final PostRepository _repo;
  UnlikePostUseCase(this._repo);
  Future<void> call(String postId, int likes) =>
      _repo.unlikePost(postId: postId, likes: likes);
}

class IsPostLikedUseCase {
  final PostRepository _repo;
  IsPostLikedUseCase(this._repo);
  Future<bool> call(String postId) => _repo.isPostLiked(postId);
}
