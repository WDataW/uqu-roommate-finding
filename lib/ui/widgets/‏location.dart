import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class IconInfo extends StatelessWidget {
  const IconInfo({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      textDirection: TextDirection.rtl,
      spacing: smallPadding,
      children: [
        Icon(
          icon,
          size: baseFontSize * 1.5,
          color: primaryColor,
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: baseFontSize,
            color: secondaryTextColor,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: baseFontSize * 1.25,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ],
    );
  }
}