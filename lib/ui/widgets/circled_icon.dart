import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class CircledIcon extends StatelessWidget {
  CircledIcon({super.key, required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: baseFontSize * 5,
      height: baseFontSize * 5,
      decoration: BoxDecoration(shape: BoxShape.circle, color: pillColor),
      child: Icon(icon, color: primaryColor, size: baseFontSize * 2.5),
    );
  }
}
