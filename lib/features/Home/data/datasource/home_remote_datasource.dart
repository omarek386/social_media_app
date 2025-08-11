import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../models/comment_model.dart';
import '../models/post_model.dart';

abstract class HomeRemoteDataSource {
  Future<void> addPost({required String content, File? image});
  Stream<List<PostModel>> watchPosts();
  Future<void> likePost({required String postId, required int likes});
  Future<void> unlikePost({required String postId, required int likes});
  Future<bool> isPostLiked(String postId);
  Future<void> addComment({required String postId, required String commentText});
  Stream<List<CommentModel>> watchComments(String postId);
  Future<File?> pickImage();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final _posts = FirebaseFirestore.instance.collection('posts');
  final _users = FirebaseFirestore.instance.collection('users');
  final SupabaseClient _supabase = Supabase.instance.client;

  File? _pickedImage;
  String? _uploadedPath;

  Future<String> _getPostDocId(String postId) async {
    return _posts
        .where('postID', isEqualTo: postId)
        .get()
        .then((v) => v.docs.first.id);
  }

  Future<String> _getUserDocId() async {
    return _users
        .where('email', isEqualTo: CacheHelper.getData(key: emailKey))
        .get()
        .then((v) => v.docs.first.id);
  }

  Future<void> _uploadImage(File image) async {
    try {
      _uploadedPath = basename(image.path);
      await _supabase.storage.from('Easy_learn').upload(_uploadedPath!, image);
    } catch (e) {
      log(e.toString());
    }
  }

  String? _getPublicUrl() {
    try {
      if (_uploadedPath == null) return null;
      return _supabase.storage.from('Easy_learn').getPublicUrl(_uploadedPath!);
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  @override
  Future<void> addPost({required String content, File? image}) async {
    try {
      if (image != null) {
        await _uploadImage(image);
      }
      final post = PostModel(
        content: content,
        imageUrl: _getPublicUrl() ?? '',
        createdAt: DateTime.now(),
        userName: CacheHelper.getData(key: nameKey),
        userImageUrl: CacheHelper.getData(key: imageUrlKey),
        userEmail: CacheHelper.getData(key: emailKey),
        userRole: CacheHelper.getData(key: roleKey),
        likes: 0,
        comments: 0,
        postID: _posts.doc().id,
      );
      await _posts.add(post.toMap());
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Stream<List<PostModel>> watchPosts() async* {
    await for (var snapshot
        in _posts.orderBy('createdAt', descending: true).snapshots()) {
      yield snapshot.docs.map((e) => PostModel.fromMap(e.data())).toList();
    }
  }

  @override
  Future<void> likePost({required String postId, required int likes}) async {
    try {
      final postDocId = await _getPostDocId(postId);
      await _posts.doc(postDocId).update({'likes': likes});
      final userId = await _getUserDocId();
      await _users.doc(userId).collection('likesPosts').add({'postId': postId});
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> unlikePost({required String postId, required int likes}) async {
    try {
      final postDocId = await _getPostDocId(postId);
      await _posts.doc(postDocId).update({'likes': likes});
      final userId = await _getUserDocId();
      final likeDocs = await _users
          .doc(userId)
          .collection('likesPosts')
          .where('postId', isEqualTo: postId)
          .get();
      for (var d in likeDocs.docs) {
        await d.reference.delete();
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> isPostLiked(String postId) async {
    try {
      final userId = await _getUserDocId();
      final likeDocs = await _users
          .doc(userId)
          .collection('likesPosts')
          .where('postId', isEqualTo: postId)
          .get();
      return likeDocs.docs.isNotEmpty;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> addComment(
      {required String postId, required String commentText}) async {
    try {
      final postDocId = await _getPostDocId(postId);
      final comment = CommentModel(
        commentText: commentText,
        commentBy: CacheHelper.getData(key: nameKey),
        commentByImageUrl: CacheHelper.getData(key: imageUrlKey),
        commentByRole: CacheHelper.getData(key: roleKey),
        createdAt: DateTime.now(),
      );
      await _posts.doc(postDocId).collection('comments').add(comment.toMap());
      await _posts
          .doc(postDocId)
          .update({'comments': FieldValue.increment(1)});
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Stream<List<CommentModel>> watchComments(String postId) async* {
    try {
      final postDocId = await _getPostDocId(postId);
      await for (var snapshot in _posts
          .doc(postDocId)
          .collection('comments')
          .orderBy('createdAt', descending: true)
          .snapshots()) {
        yield snapshot.docs
            .map((e) => CommentModel.fromMap(e.data()))
            .toList();
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<File?> pickImage() async {
    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked != null) {
        _pickedImage = File(picked.path);
      }
      return _pickedImage;
    } catch (e) {
      log(e.toString());
      return null;
    }
  }
}
