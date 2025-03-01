import 'package:flutter/foundation.dart';

import '../../../../core/utils/utils.dart';
import 'package:flutter/material.dart';

class SecretTextField extends StatefulWidget {
  const SecretTextField({
    super.key,
    required this.controller,
    required this.formKey,
    required this.hint,
    required this.label,
    required this.type,
    this.validator,
  });
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String hint;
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
                color: kPrimaryColor,
                fontSize: ScreenSize.width / 20,
                fontFamily: kBodyfont,
              ),
            ),
          ],
        ),
        SizedBox(
          height: ScreenSize.height / 60,
        ),
        TextFormField(
          obscureText: isObscure,
          cursorColor: kPrimaryColor,
          style: const TextStyle(
            color: Colors.white,
          ),
          keyboardType: widget.type,
          controller: widget.controller,
          decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: kPrimaryColor,
                width: ScreenSize.width / 250,
              ),
              borderRadius: BorderRadius.circular(
                ScreenSize.width / 40,
              ),
            ),
            fillColor: kThirdColor,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(
                ScreenSize.width / 40,
              ),
            ),
            hintText: widget.hint,
            hintStyle: TextStyle(
              color: kBGColor,
              fontSize: ScreenSize.width / 25,
              fontFamily: kBodyfont,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                isObscure ? Icons.visibility_off : Icons.visibility,
                color: kPrimaryColor,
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
