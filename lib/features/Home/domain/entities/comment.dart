class Comment {
  final String commentText;
  final String commentBy;
  final String commentByImageUrl;
  final String commentByRole;
  final DateTime createdAt;

  const Comment({
    required this.commentText,
    required this.commentBy,
    required this.commentByImageUrl,
    required this.commentByRole,
    required this.createdAt,
  });
}
