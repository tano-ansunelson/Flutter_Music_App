import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  final TextEditingController controller;
  final bool obscureText;
  final String hintText;
  const CustomField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.trim().isEmpty) {
          return "$hintText is required!";
        }
        return null;
      },
      controller: controller,
      decoration: InputDecoration(hintText: hintText),
    );
  }
}
