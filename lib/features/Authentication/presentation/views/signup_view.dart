import 'package:easy_learn/core/router/routes.dart';
import 'package:easy_learn/core/utils/custom_button.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Authentication/presentation/cubit/auth_cubit.dart';
import 'package:easy_learn/features/Authentication/presentation/widgets/normal_textfield.dart';
import 'package:easy_learn/features/Authentication/presentation/widgets/radio_type.dart';
import 'package:easy_learn/features/Authentication/presentation/widgets/secret_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:stylish_dialog/stylish_dialog.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});
  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSignUpSuccess) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.SUCCESS,
            title: Text('Success'),
            content: Text('You have successfully signed in'),
          ).show();
          Navigator.pushNamed(context, Routes.login);
        } else if (state is AuthSignUpFailed) {
          StylishDialog(
            context: context,
            alertType: StylishDialogType.ERROR,
            title: Text('Error'),
            content: Text(state.message),
          ).show();
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall:
              state is AuthSignUpLoading || state is AuthPickImageLoading,
          progressIndicator: CircularProgressIndicator(
            color: kPrimaryColor,
          ),
          child: Scaffold(
            backgroundColor: kBGColor,
            body: Padding(
              padding: EdgeInsets.only(
                left: ScreenSize.width / 30,
                right: ScreenSize.width / 30,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: ScreenSize.height / 15,
                    ),
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: ScreenSize.width / 5,
                          backgroundImage:
                              context.read<AuthCubit>().image == null
                                  ? AssetImage(
                                      "assets/images/avatar.png",
                                    )
                                  : FileImage(context.read<AuthCubit>().image!),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: IconButton(
                            style: IconButton.styleFrom(
                                shape: CircleBorder(),
                                backgroundColor: kBGColor),
                            icon: Icon(
                              Icons.camera_alt,
                              color: kPrimaryColor,
                              size: ScreenSize.width / 15,
                            ),
                            onPressed: () {
                              context.read<AuthCubit>().pickImage();
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: ScreenSize.height / 30,
                    ),
                    Row(
                      children: [
                        Text(
                          "Sign UP",
                          style: TextStyle(
                            color: kPrimaryColor,
                            fontSize: ScreenSize.width / 10,
                            fontWeight: FontWeight.bold,
                            fontFamily: kHeaderfont,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                    NormalTextfield(
                      controller: context.read<AuthCubit>().nameUP,
                      type: TextInputType.name,
                      label: "Name",
                      formKey: context.read<AuthCubit>().nameKey,
                      hint: "Enter your name",
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                    NormalTextfield(
                      controller: context.read<AuthCubit>().phoneUP,
                      type: TextInputType.phone,
                      label: "Phone Number",
                      formKey: context.read<AuthCubit>().phoneKey,
                      hint: "Enter your phone number",
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                    NormalTextfield(
                      controller: context.read<AuthCubit>().emailUP,
                      type: TextInputType.emailAddress,
                      label: "Email",
                      formKey: context.read<AuthCubit>().emailKey,
                      hint: "Enter your email",
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                    SecretTextField(
                      controller: context.read<AuthCubit>().passwordUP,
                      formKey: context.read<AuthCubit>().passwordKey,
                      hint: "Enter your password",
                      label: "Password",
                      type: TextInputType.visiblePassword,
                    ),
                    SizedBox(
                      height: ScreenSize.height / 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RadioTypeWidget(
                          title: "Student",
                          userType: context.read<AuthCubit>().userType,
                          onChange: (value) {
                            setState(() {
                              context.read<AuthCubit>().userType = value;
                            });
                          },
                        ),
                        RadioTypeWidget(
                          title: "Instructor",
                          userType: context.read<AuthCubit>().userType,
                          onChange: (value) {
                            setState(() {
                              context.read<AuthCubit>().userType = value;
                            });
                          },
                        ),
                        RadioTypeWidget(
                          title: "Graduated",
                          userType: context.read<AuthCubit>().userType,
                          onChange: (value) {
                            setState(() {
                              context.read<AuthCubit>().userType = value;
                            });
                          },
                        ),
                      ],
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                    CustomButton(
                      text: "Sign Up",
                      onTap: () {
                        context.read<AuthCubit>().signUp();
                      },
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account? ",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: ScreenSize.width / 20,
                            fontFamily: kBodyfont,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, Routes.login);
                          },
                          child: Text(
                            "Sign In", // Replace with your desired text
                            style: TextStyle(
                              color: kPrimaryColor,
                              fontSize: ScreenSize.width / 20,
                              fontFamily: kBodyfont,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
