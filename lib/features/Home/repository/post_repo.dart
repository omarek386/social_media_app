import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/services/database/cache_helper.dart';
import '../data/post_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/cach_keys.dart';

class PostRepo {
  final CollectionReference<Map<String, dynamic>> _firebaseStore =
      FirebaseFirestore.instance.collection('posts');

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

  Future<String> getPostDocId(String postId) async {
    return await _firebaseStore
        .where('postID', isEqualTo: postId)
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

  Future<void> likePost({required String postId, required int likes}) async {
    try {
      await getPostDocId(postId).then((value) async {
        await _firebaseStore.doc(value).update({'likes': likes});
      });
    } on FirebaseException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
