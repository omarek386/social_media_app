import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../data/models/comment_model.dart';
import '../../data/models/post_model.dart';

class PostRepo {
  final CollectionReference<Map<String, dynamic>> _firebaseStore =
      FirebaseFirestore.instance.collection('posts');

  final CollectionReference<Map<String, dynamic>> _firebaseStoreUsers =
      FirebaseFirestore.instance.collection('users');

  // * Add Post

  Future<void> addPost({required String content}) async {
    try {
      await uploadImage();
      await getDownloadUrl();
      PostModel post = PostModel(
        content: content,
        imageUrl: imageUrl ?? '',
        createdAt: DateTime.now(),
        userName: CacheHelper.getData(key: nameKey),
        userImageUrl: CacheHelper.getData(key: imageUrlKey),
        userEmail: CacheHelper.getData(key: emailKey),
        userRole: CacheHelper.getData(key: roleKey),
        likes: 0,
        comments: 0,
        postID: _firebaseStore.doc().id,
      );
      await _firebaseStore.add(post.toMap());
      log(await getPostDocId(post.postID));
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // * Image Upload

  File? postImage;

  Future<void> imagePick() async {
    try {
      XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image != null) {
        postImage = File(image.path);
      }
    } on Exception catch (e) {
      log(e.toString());
    }
  }

  SupabaseClient supabaseClient = Supabase.instance.client;
  String? path;

  Future<void> uploadImage() async {
    if (postImage != null) {
      try {
        path = basename(postImage!.path);
        await supabaseClient.storage
            .from('Easy_learn')
            .upload(path!, postImage!);
      } catch (e) {
        log(e.toString());
      }
    }
  }

  String? imageUrl;

  getDownloadUrl() {
    try {
      imageUrl = supabaseClient.storage.from('Easy_learn').getPublicUrl(path!);
    } catch (e) {
      log(e.toString());
    }
  }

  // * Ids

  Future<String> getPostDocId(String postId) async {
    return await _firebaseStore
        .where('postID', isEqualTo: postId)
        .get()
        .then((value) => value.docs.first.id);
  }

  Future<String> getUserDocId() async {
    return _firebaseStoreUsers
        .where('email', isEqualTo: CacheHelper.getData(key: emailKey))
        .get()
        .then((value) => value.docs.first.id);
  }
  // Future<void> deletePost(String docId) async {
  //   try {
  //     await _firebaseStore.doc(docId).delete();
  //   } on FirebaseException catch (e) {
  //     throw Exception(e.message);
  //   } catch (e) {
  //     throw Exception(e.toString());
  //   }
  // }

  // * Comments
  Future<void> addCommentToPost(
      {required String postId, required String commentText}) async {
    try {
      String postDocId = await getPostDocId(postId);
      CommentModel comment = CommentModel(
        commentText: commentText,
        commentBy: CacheHelper.getData(key: nameKey),
        commentByImageUrl: CacheHelper.getData(key: imageUrlKey),
        commentByRole: CacheHelper.getData(key: roleKey),
        createdAt: DateTime.now(),
      );
      await _firebaseStore
          .doc(postDocId)
          .collection('comments')
          .add(comment.toMap());

      await _firebaseStore
          .doc(postDocId)
          .update({'comments': FieldValue.increment(1)});
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  // * Likes

  Future<void> addLikeToUser(String postId) async {
    try {
      await getUserDocId().then((userId) async {
        await _firebaseStoreUsers
            .doc(userId)
            .collection('likesPosts')
            .add({'postId': postId});
      });
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> likePost({required String postId, required int likes}) async {
    try {
      await getPostDocId(postId).then((value) async {
        await _firebaseStore.doc(value).update({'likes': likes});
        await addLikeToUser(postId);
      });
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<bool> isPostLiked(String postId) async {
    try {
      return await getUserDocId().then((userId) async {
        return await _firebaseStoreUsers
            .doc(userId)
            .collection('likesPosts')
            .where('postId', isEqualTo: postId)
            .get()
            .then((value) => value.docs.isNotEmpty);
      });
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> unLikePost(String postId, int likes) async {
    try {
      await getPostDocId(postId).then((value) async {
        await _firebaseStore.doc(value).update({'likes': likes});
      });
      await getUserDocId().then((userId) async {
        await _firebaseStoreUsers
            .doc(userId)
            .collection('likesPosts')
            .where('postId', isEqualTo: postId)
            .get()
            .then((value) {
          for (var element in value.docs) {
            element.reference.delete();
          }
        });
      });
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
