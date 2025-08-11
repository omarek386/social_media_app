import '../../domain/entities/comment.dart';

class CommentModel {
  final String commentText;
  final String commentBy;
  final String commentByImageUrl;
  final String commentByRole;
  final DateTime createdAt;

  CommentModel({
    required this.commentText,
    required this.commentBy,
    required this.commentByImageUrl,
    required this.commentByRole,
    required this.createdAt,
  });

  factory CommentModel.fromMap(Map<String, dynamic> map) {
    return CommentModel(
      commentText: map['commentText'],
      commentBy: map['commentBy'],
      commentByImageUrl: map['commentByImageUrl'],
      commentByRole: map['commentByRole'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'commentText': commentText,
      'commentBy': commentBy,
      'commentByImageUrl': commentByImageUrl,
      'commentByRole': commentByRole,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Comment toEntity() => Comment(
        commentText: commentText,
        commentBy: commentBy,
        commentByImageUrl: commentByImageUrl,
        commentByRole: commentByRole,
        createdAt: createdAt,
      );

  factory CommentModel.fromEntity(Comment comment) => CommentModel(
        commentText: comment.commentText,
        commentBy: comment.commentBy,
        commentByImageUrl: comment.commentByImageUrl,
        commentByRole: comment.commentByRole,
        createdAt: comment.createdAt,
      );
}
