import 'dart:developer';
import 'package:easy_learn/core/constants/cach_keys.dart';
import 'package:easy_learn/core/services/database/cache_helper.dart';
import 'package:easy_learn/features/Authentication/data/user_model.dart';
import 'package:easy_learn/features/Chats/presentation/widgets/recive_message.dart';
import 'package:easy_learn/features/Chats/presentation/widgets/send_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/chat_cubit.dart';

class UserChatScreen extends StatelessWidget {
  const UserChatScreen({super.key, required this.user});
  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBGColor,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: kBGColor,
        centerTitle: true,
        title: Row(
          spacing: 10.w,
          children: [
            CircleAvatar(
              radius: 22.r,
              backgroundImage: user.profileImage == ''
                  ? const AssetImage('assets/images/avatar.png')
                  : NetworkImage(user.profileImage),
            ),
            SizedBox(
              width: 10.w,
            ),
            Text(
              user.name,
              style: TextStyle(
                color: Colors.white,
                fontSize: 25.sp,
                fontFamily: kHeaderfont,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          StreamBuilder(
            stream: BlocProvider.of<ChatCubit>(context)
                .getMessages(receiverEmail: user.email),
            builder: (BuildContext context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: kPrimaryColor,
                  ),
                );
              } else if (snapshot.hasError) {
                log(snapshot.error.toString());
                return const Center(
                  child: Text('An error occurred'),
                );
              } else if (!snapshot.hasData) {
                return const Center(
                  child: Text('No messages'),
                );
              } else if (snapshot.hasData) {
                // List<MessageModel> messages = snapshot.data!.docs
                log(snapshot.data.toString());
                if (snapshot.data != null) {
                  // Call scrollToBottom only once when data changes, not for each list item
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.read<ChatCubit>().scrollToBottom();
                  });

                  return Expanded(
                    child: ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      controller: context.read<ChatCubit>().scrollController,
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        // Remove the WidgetsBinding call from here
                        return snapshot.data![index].senderEmail ==
                                CacheHelper.getData(key: emailKey)
                            ? SendMessageWidget(
                                message: snapshot.data![index].message,
                                time:
                                    snapshot.data![index].timestamp.toString())
                            : ReciveMessageWidget(
                                message: snapshot.data![index].message,
                                time:
                                    snapshot.data![index].timestamp.toString());
                      },
                    ),
                  );
                } else {
                  return const Center(
                    child: Text('No messages'),
                  );
                }
              } else {
                return const Center(
                  child: Text('No messages'),
                );
              }
            },
          ),
          SendMessageButton(user: user),
        ],
      ),
    );
  }
}

class SendMessageButton extends StatelessWidget {
  const SendMessageButton({
    super.key,
    required this.user,
  });
  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 10.h,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: context.read<ChatCubit>().messageController,
              cursorColor: kPrimaryColor,
              style: const TextStyle(
                color: Colors.white,
              ),
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: kPrimaryColor,
                    width: 2.w,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: kPrimaryColor,
                    width: 2.w,
                  ),
                ),
                hintText: 'Type a message',
                hintStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontFamily: kBodyfont,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 10.w,
          ),
          CircleAvatar(
            radius: 20.r,
            backgroundColor: kPrimaryColor,
            child: IconButton(
              onPressed: () {
                final chatCubit = context.read<ChatCubit>();
                chatCubit.sendMessage(
                  receiverEmail: user.email,
                  receiverName: user.name,
                  receiverImage: user.profileImage,
                );
                chatCubit.messageController.clear();
              },
              icon: const Icon(
                Icons.send,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
