import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Authentication/data/user_model.dart';
import '../../domain/entities/message.dart';
import '../../domain/entities/active_chat.dart';
import '../../domain/usecases/get_users.dart';
import '../../domain/usecases/send_message.dart';
import '../../domain/usecases/watch_messages.dart';
import '../../domain/usecases/watch_active_chats.dart';
import '../../di/chat_dependency_injection.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit({
    GetChatUsersUseCase? getUsersUseCase,
    SendMessageUseCase? sendMessageUseCase,
    WatchMessagesUseCase? watchMessagesUseCase,
    WatchActiveChatsUseCase? watchActiveChatsUseCase,
  })  : _getUsers = getUsersUseCase ?? sl<GetChatUsersUseCase>(),
        _sendMessage = sendMessageUseCase ?? sl<SendMessageUseCase>(),
        _watchMessages = watchMessagesUseCase ?? sl<WatchMessagesUseCase>(),
        _watchActiveChats =
            watchActiveChatsUseCase ?? sl<WatchActiveChatsUseCase>(),
        super(ChatInitial());

  final GetChatUsersUseCase _getUsers;
  final SendMessageUseCase _sendMessage;
  final WatchMessagesUseCase _watchMessages;
  final WatchActiveChatsUseCase _watchActiveChats;

  Future<List<UserModel>> getUsers() => _getUsers();

  scrollToBottom() {
    scrollController.animateTo(
      scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  Future<void> sendMessage(
      {required String receiverEmail,
      required String receiverName,
      required String receiverImage}) async {
    try {
      emit(SendingMessage());
      await _sendMessage(
        text: messageController.text,
        receiverEmail: receiverEmail,
        receiverName: receiverName,
        receiverImage: receiverImage,
      );
      messageController.clear();
      Future.delayed(const Duration(milliseconds: 100), () {
        scrollToBottom();
      });

      emit(MessageSent());
    } catch (e) {
      emit(MessageSendError(message: e.toString()));
    }
  }

  Stream<List<Message>> getMessages({required String receiverEmail}) =>
      _watchMessages(receiverEmail);

  Stream<List<ActiveChat>> getActiveChats() => _watchActiveChats();
}
