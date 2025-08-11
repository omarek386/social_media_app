import '../entities/post.dart';
import '../entities/comment.dart';

abstract class PostRepository {
  Future<void> addPost(String content);
  Future<void> pickImage();
  String? get pickedImagePath; // for UI preview
  Future<void> likePost({required String postId, required int likes});
  Future<void> unlikePost({required String postId, required int likes});
  Future<bool> isPostLiked(String postId);
  Future<void> addComment({required String postId, required String commentText});
  Stream<List<Post>> watchPosts();
  Stream<List<Comment>> watchComments(String postId);
}
