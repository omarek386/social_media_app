import 'dart:io';

import '../../domain/entities/comment.dart';
import '../../domain/entities/post.dart';
import '../../domain/repository/post_repository.dart';
import '../datasource/home_remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final HomeRemoteDataSource remote;
  PostRepositoryImpl(this.remote);

  File? _image; // keep reference to picked image (UI can read path)

  @override
  Future<void> addPost(String content) async {
    await remote.addPost(content: content, image: _image);
    _image = null; // reset after upload
  }

  @override
  Future<void> pickImage() async {
    _image = await remote.pickImage();
  }

  @override
  String? get pickedImagePath => _image?.path;

  @override
  Future<void> likePost({required String postId, required int likes}) =>
      remote.likePost(postId: postId, likes: likes);

  @override
  Future<void> unlikePost({required String postId, required int likes}) =>
      remote.unlikePost(postId: postId, likes: likes);

  @override
  Future<bool> isPostLiked(String postId) => remote.isPostLiked(postId);

  @override
  Future<void> addComment({required String postId, required String commentText}) =>
      remote.addComment(postId: postId, commentText: commentText);

  @override
  Stream<List<Post>> watchPosts() => remote
      .watchPosts()
      .map((models) => models.map((m) => m.toEntity()).toList());

  @override
  Stream<List<Comment>> watchComments(String postId) => remote
      .watchComments(postId)
      .map((models) => models.map((m) => m.toEntity()).toList());
}
