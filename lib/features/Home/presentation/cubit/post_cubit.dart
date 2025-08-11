import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/post.dart';
import '../../domain/entities/comment.dart';
import '../../domain/usecases/add_post.dart';
import '../../domain/usecases/pick_image.dart';
import '../../domain/usecases/like_post.dart';
import '../../domain/usecases/add_comment.dart';
import '../../domain/usecases/watch_posts.dart';
import '../../domain/usecases/watch_comments.dart';
import '../../di/home_dependency_injection.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit({
    AddPostUseCase? addPostUseCase,
    PickPostImageUseCase? pickImageUseCase,
    LikePostUseCase? likePostUseCase,
    UnlikePostUseCase? unlikePostUseCase,
    IsPostLikedUseCase? isPostLikedUseCase,
    AddCommentUseCase? addCommentUseCase,
    WatchPostsUseCase? watchPostsUseCase,
    WatchCommentsUseCase? watchCommentsUseCase,
  })  : _addPost = addPostUseCase ?? sl<AddPostUseCase>(),
        _pickImage = pickImageUseCase ?? sl<PickPostImageUseCase>(),
        _likePost = likePostUseCase ?? sl<LikePostUseCase>(),
        _unlikePost = unlikePostUseCase ?? sl<UnlikePostUseCase>(),
        _isPostLiked = isPostLikedUseCase ?? sl<IsPostLikedUseCase>(),
        _addComment = addCommentUseCase ?? sl<AddCommentUseCase>(),
        _watchPosts = watchPostsUseCase ?? sl<WatchPostsUseCase>(),
        _watchComments = watchCommentsUseCase ?? sl<WatchCommentsUseCase>(),
        super(PostInitial());

  final TextEditingController contentController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController commentController = TextEditingController();

  final AddPostUseCase _addPost;
  final PickPostImageUseCase _pickImage;
  final LikePostUseCase _likePost;
  final UnlikePostUseCase _unlikePost;
  final IsPostLikedUseCase _isPostLiked;
  final AddCommentUseCase _addComment;
  final WatchPostsUseCase _watchPosts;
  final WatchCommentsUseCase _watchComments;

  File? postImage;

  void imagePick() async {
    try {
      emit(PostUploadLoading());
  await _pickImage();
  final path = _pickImage.path;
      if (path != null) postImage = File(path);
      emit(PostImagePicked());
    } catch (e) {
      emit(PostImageError(e.toString()));
    }
  }

  void addPost() async {
    emit(PostUploadLoading());
    try {
  await _addPost(contentController.text);
      emit(PostUploadSuccess());
      contentController.clear();
      postImage = null;
    } catch (e) {
      emit(PostUploadError(e.toString()));
    }
  }

  Stream<List<Post>> getPostList() => _watchPosts();

  Future<void> addLike({required String postID, required int likes}) async {
    try {
  await _likePost(postID, likes);
    } catch (e) {
      emit(PostUploadError(e.toString()));
    }
  }

  Future<bool> isPostLiked({required String postID}) async {
    try {
  return await _isPostLiked(postID);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> unlikePost({required String postID, required int likes}) async {
    try {
  await _unlikePost(postID, likes);
    } catch (e) {
      emit(PostUploadError(e.toString()));
    }
  }

  Future<void> addComment({required String postID}) async {
    emit(PostCommentLoading());
    try {
  await _addComment(postID, commentController.text);
      emit(PostCommentAdded());
    } catch (e) {
      emit(PostCommentError(e.toString()));
    } finally {
      commentController.clear();
    }
  }

  Stream<List<Comment>> getComments({required String postID}) =>
      _watchComments(postID);
}
