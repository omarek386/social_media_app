import 'package:easy_learn/core/utils/utils.dart';
import 'package:flutter/material.dart';

class SecretTextField extends StatefulWidget {
  const SecretTextField(
      {super.key,
      required this.controller,
      required this.formKey,
      required this.hint,
      required this.label,
      required this.type});
  final TextEditingController controller;
  final GlobalKey<FormState> formKey;
  final String hint;
  final String label;
  final TextInputType type;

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
        Form(
          key: widget.formKey,
          child: TextFormField(
            obscureText: isObscure,
            style: TextStyle(
              color: Colors.white,
            ),
            keyboardType: widget.type,
            controller: widget.controller,
            decoration: InputDecoration(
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
              if (value == null || value.isEmpty) {
                return 'Please enter Your ${widget.label}';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
