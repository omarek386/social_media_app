import 'package:easy_learn/features/Chats/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/utils/utils.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBGColor,
      appBar: AppBar(
        backgroundColor: kBGColor,
        automaticallyImplyLeading: false,
        title: Text(
          'Chats',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25.sp,
            fontFamily: kHeaderfont,
          ),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, Routes.usersView);
        },
        backgroundColor: kPrimaryColor,
        child: const Icon(
          Icons.message,
          color: Colors.black,
        ),
      ),
      body: StreamBuilder(
        stream: BlocProvider.of<ChatCubit>(context).getActiveChats(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.pushNamed(context, Routes.userChat,
                        arguments: snapshot.data![index].user);
                  },
                  title: Text(
                    snapshot.data![index].user.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontFamily: kBodyfont,
                    ),
                  ),
                  subtitle: Text(
                    snapshot.data![index].lastMessage,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontFamily: kBodyfont,
                    ),
                  ),
                  leading: CircleAvatar(
                    backgroundImage: snapshot
                            .data![index].user.profileImage.isNotEmpty
                        ? NetworkImage(snapshot.data![index].user.profileImage)
                        : const AssetImage('assets/images/avatar.png'),
                  ),
                );
              },
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}
