import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class MainHeading extends StatelessWidget {
  const MainHeading({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        vertical: largePadding,
        horizontal: 0,
      ),
      child: Text(
        text,
        style: TextStyle(
          //fontSize: headingFontSize,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
