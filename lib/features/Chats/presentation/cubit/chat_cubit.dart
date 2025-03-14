import 'package:easy_learn/features/Chats/repository/chat_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Authentication/data/user_model.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  ChatRepository chatRepo = ChatRepository();

  Future<List<UserModel>> getUsers() async {
    try {
      return await chatRepo.getAllUsers();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  TextEditingController messageController = TextEditingController();

  Future<void> sendMessage(
      {required String receiverEmail,
      required String receiverName,
      required String receiverImage}) async {
    try {
      emit(SendingMessage());
      await chatRepo.sendMessage(
          message: messageController.text,
          receiverEmail: receiverEmail,
          receiverName: receiverName,
          receiverImage: receiverImage);
      messageController.clear();
      emit(MessageSent());
    } catch (e) {
      emit(MessageSendError(message: e.toString()));
    }
  }
}
