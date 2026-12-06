import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class SecondaryHeading extends StatelessWidget {
  const SecondaryHeading({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: secondaryHeadingFontSize,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
        textAlign: TextAlign.right,
      ),
    );
  }
}
