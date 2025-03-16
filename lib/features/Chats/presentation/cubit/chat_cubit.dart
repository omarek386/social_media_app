import 'package:easy_learn/features/Chats/data/message_model.dart';
import 'package:easy_learn/features/Chats/repository/chat_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Authentication/data/user_model.dart';
import '../../data/active_chat_model.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  final ChatRepository _chatRepository = ChatRepository();

  Future<List<UserModel>> getUsers() async {
    try {
      return await _chatRepository.getAllUsers();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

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
      await _chatRepository.sendMessage(
          message: messageController.text,
          receiverEmail: receiverEmail,
          receiverName: receiverName,
          receiverImage: receiverImage);
      messageController.clear();
      Future.delayed(const Duration(milliseconds: 100), () {
        scrollToBottom();
      });

      emit(MessageSent());
    } catch (e) {
      emit(MessageSendError(message: e.toString()));
    }
  }

  Stream<List<MessageModel>> getMessages(
      {required String receiverEmail}) async* {
    yield* _chatRepository.getMessages(receiverEmail: receiverEmail);
  }

  Stream<List<ActiveChatModel>> getActiveChats() async* {
    yield* _chatRepository.getActiveChats();
  }
}
