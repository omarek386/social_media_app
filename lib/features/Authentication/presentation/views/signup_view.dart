import '../../../../core/router/routes.dart';
import '../../../../core/utils/custom_button.dart';
import '../../../../core/utils/utils.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/normal_textfield.dart';
import '../widgets/radio_type.dart';
import '../widgets/secret_textfield.dart';
import '../widgets/signin_from_signup.dart';
import '../widgets/signup_image.dart';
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
                    SignupImage(),
                    SizedBox(
                      height: ScreenSize.height / 30,
                    ),
                    //* Sign Up Text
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
                    //* Name Textfield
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
                    //* Phone Textfield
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
                    //* Email Textfield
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
                    //* Password Textfield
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
                    //* Radio Buttons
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
                    //* Sign Up Button
                    CustomButton(
                      text: "Sign Up",
                      onTap: () {
                        context.read<AuthCubit>().signUp();
                      },
                    ),
                    SizedBox(
                      height: ScreenSize.height / 20,
                    ),
                    SigninFromSignup(),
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
