import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/cach_keys.dart';
import '../../../../core/services/database/cache_helper.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';
import '../../../../generated/l10n.dart';
import '../../../Authentication/data/user_model.dart';
import '../cubit/chat_cubit.dart';
import '../widgets/recive_message.dart';
import '../widgets/send_message.dart';
import '../widgets/send_message_button.dart';

class UserChatScreen extends StatelessWidget {
  const UserChatScreen({super.key, required this.user, required this.theme});
  final UserModel user;
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: theme.kBGColor,
      appBar: AppBar(
        backgroundColor: theme.kBGColor,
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
                return Center(
                  child: CircularProgressIndicator(
                    color: theme.kPrimaryColor,
                  ),
                );
              } else if (snapshot.hasError) {
                log(snapshot.error.toString());
                return Center(
                  child: Text(S.of(context).somethingWentWrong),
                );
              } else if (!snapshot.hasData) {
                return Center(
                  child: Text(S.of(context).noMessages),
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
                                theme: theme,
                                message: snapshot.data![index].message,
                                time:
                                    snapshot.data![index].timestamp.toString())
                            : ReciveMessageWidget(
                                theme: theme,
                                message: snapshot.data![index].message,
                                time:
                                    snapshot.data![index].timestamp.toString());
                      },
                    ),
                  );
                } else {
                  return Center(
                    child: Text(S.of(context).noMessages),
                  );
                }
              } else {
                return Center(
                  child: Text(S.of(context).noMessages),
                );
              }
            },
          ),
          SendMessageButton(
            user: user,
            theme: theme,
          ),
        ],
      ),
    );
  }
}
