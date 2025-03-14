import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Chats/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/router/routes.dart';

class UsersView extends StatelessWidget {
  const UsersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: kBGColor,
        appBar: AppBar(
          backgroundColor: kBGColor,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text('Users',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 25.sp,
                  fontFamily: kHeaderfont)),
          centerTitle: true,
        ),
        body: FutureBuilder(
          future: context.read<ChatCubit>().getUsers(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            } else {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 30.r,
                      backgroundImage: snapshot.data![index].profileImage == ''
                          ? const AssetImage('assets/images/avatar.png')
                          : NetworkImage(snapshot.data![index].profileImage),
                    ),
                    title: Text(
                      snapshot.data![index].name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontFamily: kBodyfont,
                      ),
                    ),
                    subtitle: Text(
                      snapshot.data![index].email,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15.sp,
                        fontFamily: kBodyfont,
                      ),
                    ),
                    onTap: () {
                      Navigator.pushNamed(context, Routes.userChat,
                          arguments: snapshot.data![index]);
                    },
                  );
                },
              );
            }
          },
        ));
  }
}
