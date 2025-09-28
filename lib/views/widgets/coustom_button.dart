import 'package:flutter/material.dart';

class CoustomButton extends StatelessWidget {
  const CoustomButton({super.key, required this.onPressed, required this.text});
  final void Function()? onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(fontSize: 30, color: Colors.grey[900]),
      ),
    );
  }
}
