import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import '../../repository/post_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/post_model.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit() : super(PostInitial());
  final TextEditingController contentController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final PostRepo _postRepo = PostRepo();

  void addPost() async {
    emit(PostUploadLoading());
    try {
      await _postRepo.addPost(content: contentController.text);
      emit(PostUploadSuccess());
    } catch (e) {
      emit(PostUploadError(e.toString()));
    }
  }

  File? postImage;

  void imagePick() async {
    try {
      emit(PostUploadLoading());
      await _postRepo.imagePick();
      postImage = _postRepo.postImage;
      emit(PostImagePicked());
    } catch (e) {
      emit(PostImageError(e.toString()));
    }
  }

  Stream<List<PostModel>> getPostList() async* {
    await for (var snapshot in FirebaseFirestore.instance
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots()) {
      yield snapshot.docs.map((e) => PostModel.fromMap(e.data())).toList();
    }
  }

  Future<void> addLike({required String postID, required int likes}) async {
    try {
      await _postRepo.likePost(postId: postID, likes: likes);
    } catch (e) {
      emit(PostUploadError(e.toString()));
    }
  }

  Future<bool> isPostLiked({required String postID}) async {
    try {
      return await _postRepo.isPostLiked(postID);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> unlikePost({required String postID, required int likes}) async {
    try {
      await _postRepo.unLikePost(postID, likes);
    } catch (e) {
      emit(PostUploadError(e.toString()));
    }
  }
}
