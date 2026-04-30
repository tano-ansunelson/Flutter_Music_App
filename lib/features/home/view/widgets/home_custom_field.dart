import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  final TextEditingController? controller;
  final bool readOnly;
  final String hintText;
  final VoidCallback? onTap;
  const CustomField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onTap,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      readOnly: readOnly,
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
