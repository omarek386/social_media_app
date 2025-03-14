part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class ChatLoading extends ChatState {}

final class ChatUsersLoaded extends ChatState {
  final List<UserModel> users;

  ChatUsersLoaded({required this.users});
}

final class ChatError extends ChatState {
  final String message;

  ChatError({required this.message});
}
