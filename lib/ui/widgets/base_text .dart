import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class BaseText extends StatelessWidget {
  const BaseText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        text,
        style: TextStyle(fontSize: baseFontSize, color: textColor),
        textAlign: TextAlign.right,
      ),
    );
  }
}
