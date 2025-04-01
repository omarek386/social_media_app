import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';
import '../../../Authentication/data/user_model.dart';
import '../cubit/chat_cubit.dart';

class SendMessageButton extends StatelessWidget {
  const SendMessageButton({
    super.key,
    required this.user,
    required this.theme,
  });
  final UserModel user;
  final ThemeClass theme;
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
              cursorColor: theme.kPrimaryColor,
              style: const TextStyle(
                color: Colors.white,
              ),
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: theme.kPrimaryColor,
                    width: 2.w,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: theme.kPrimaryColor,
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
            backgroundColor: theme.kPrimaryColor,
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
