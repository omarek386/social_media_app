import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/chat_cubit.dart';

class UsersView extends StatelessWidget {
  const UsersView({super.key, required this.theme});
  final ThemeClass theme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: theme.kBGColor,
        appBar: AppBar(
          backgroundColor: theme.kBGColor,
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
