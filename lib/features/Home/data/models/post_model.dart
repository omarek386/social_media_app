import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/post.dart';

class PostModel {
  final String content;
  final String imageUrl;
  final DateTime createdAt;
  final String userName;
  final String userImageUrl;
  final String userEmail;
  final String userRole;
  final int likes;
  final int comments;
  final String postID;

  PostModel({
    required this.content,
    required this.imageUrl,
    required this.createdAt,
    required this.userName,
    required this.userImageUrl,
    required this.userEmail,
    required this.userRole,
    required this.likes,
    required this.comments,
    required this.postID,
  });

  toMap() {
    return {
      'content': content,
      'imageUrl': imageUrl,
      'createdAt': createdAt,
      'userName': userName,
      'userImageUrl': userImageUrl,
      'userEmail': userEmail,
      'userRole': userRole,
      'likes': likes,
      'comments': comments,
      'postID': postID,
    };
  }

  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      content: map['content'],
      imageUrl: map['imageUrl'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      userName: map['userName'],
      userImageUrl: map['userImageUrl'],
      userEmail: map['userEmail'],
      userRole: map['userRole'],
      likes: map['likes'],
      comments: map['comments'],
      postID: map['postID'],
    );
  }

  Post toEntity() => Post(
        content: content,
        imageUrl: imageUrl,
        createdAt: createdAt,
        userName: userName,
        userImageUrl: userImageUrl,
        userEmail: userEmail,
        userRole: userRole,
        likes: likes,
        comments: comments,
        postID: postID,
      );

  factory PostModel.fromEntity(Post post) => PostModel(
        content: post.content,
        imageUrl: post.imageUrl,
        createdAt: post.createdAt,
        userName: post.userName,
        userImageUrl: post.userImageUrl,
        userEmail: post.userEmail,
        userRole: post.userRole,
        likes: post.likes,
        comments: post.comments,
        postID: post.postID,
      );
}
