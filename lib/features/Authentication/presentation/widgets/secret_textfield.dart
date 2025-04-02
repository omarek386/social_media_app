import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/themes/theme_class.dart';
import '../../../../core/utils/utils.dart';

class SecretTextField extends StatefulWidget {
  const SecretTextField({
    super.key,
    required this.controller,
    required this.formKey,
    required this.hint,
    required this.label,
    required this.type,
    required this.theme,
    this.validator,
  });
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String hint;
  final ThemeClass theme;
  final String label;
  final TextInputType type;
  final String? Function(String?)? validator;

  @override
  State<SecretTextField> createState() => _SecretTextFieldState();
}

class _SecretTextFieldState extends State<SecretTextField> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              widget.label,
              style: TextStyle(
                color: widget.theme.inputTextColor,
                fontSize: ScreenUtil.defaultSize.width / 20,
                fontFamily: kBodyfont,
              ),
            ),
          ],
        ),
        SizedBox(
          height: ScreenUtil.defaultSize.height / 60,
        ),
        TextFormField(
          style: TextStyle(
            color: widget.theme.inputTextColor,
            fontSize: ScreenUtil.defaultSize.width / 25,
            fontFamily: kBodyfont,
          ),
          obscureText: isObscure,
          cursorColor: widget.theme.kPrimaryColor,
          keyboardType: widget.type,
          controller: widget.controller,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: widget.theme.kPrimaryColor,
                width: ScreenUtil.defaultSize.width / 250,
              ),
              borderRadius: BorderRadius.circular(
                ScreenUtil.defaultSize.width / 40,
              ),
            ),
            fillColor: widget.theme.kThirdColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                ScreenUtil.defaultSize.width / 40,
              ),
            ),
            hintText: widget.hint,
            hintStyle: TextStyle(
              color: widget.theme.inputTextColor,
              fontSize: ScreenUtil.defaultSize.width / 25,
              fontFamily: kBodyfont,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                isObscure ? Icons.visibility_off : Icons.visibility,
                color: widget.theme.kPrimaryColor,
              ),
              onPressed: () {
                setState(() {
                  isObscure = !isObscure;
                });
              },
            ),
          ),
          validator: (value) {
            if (kDebugMode) {
              print("Password validator called with value: $value");
            } // Debugging print
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            if (value.length < 8) {
              return 'Password must be at least 8 characters';
            }
            return null;
          },
        ),
      ],
    );
  }
}
