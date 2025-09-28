import 'package:flutter/material.dart';

class CustomTextFeild extends StatelessWidget {
  const CustomTextFeild({
    super.key,
    required this.textInputType,
    required this.labelText,
    required this.icon,
    required this.controller,
    required this.validator,
  });
  final TextInputType? textInputType;
  final String labelText;
  final Icon icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: textInputType,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        prefixIcon: icon,
      ),
      validator: validator,
    );
  }
}
