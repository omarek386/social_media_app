class Post {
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

  const Post({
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
}
