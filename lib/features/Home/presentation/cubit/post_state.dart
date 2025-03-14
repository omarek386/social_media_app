part of 'post_cubit.dart';

@immutable
sealed class PostState {}

final class PostInitial extends PostState {}

final class PostLoading extends PostState {}

final class PostLoaded extends PostState {
  final List<PostModel> posts;

  PostLoaded(this.posts);
}

final class PostError extends PostState {
  final String message;

  PostError(this.message);
}

final class PostImagePicked extends PostState {}

final class PostImageError extends PostState {
  final String message;

  PostImageError(this.message);
}

final class PostUploadSuccess extends PostState {}

final class PostUploadError extends PostState {
  final String message;

  PostUploadError(this.message);
}

final class PostUploadLoading extends PostState {}

final class PostCommentAdded extends PostState {}

final class PostCommentError extends PostState {
  final String message;

  PostCommentError(this.message);
}

final class PostCommentLoading extends PostState {}
