import 'package:easy_learn/features/Authentication/data/user_model.dart';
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
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return SendMessageWidget(
                  message: 'Hello dfgszdfgsgdsdfsdgfsd dfgdfg dfgdfg',
                  time: '12:00',
                );
              },
            ),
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
