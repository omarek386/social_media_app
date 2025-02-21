import 'package:easy_learn/core/utils/utils.dart';
import 'package:flutter/material.dart';

class NormalTextfield extends StatelessWidget {
  const NormalTextfield(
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
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              label,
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
          key: formKey,
          child: TextFormField(
            style: TextStyle(
              color: Colors.white,
            ),
            keyboardType: type,
            controller: controller,
            decoration: InputDecoration(
              fillColor: kThirdColor,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  ScreenSize.width / 40,
                ),
              ),
              hintText: hint,
              hintStyle: TextStyle(
                color: kBGColor,
                fontSize: ScreenSize.width / 25,
                fontFamily: kBodyfont,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter Your $label';
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}
