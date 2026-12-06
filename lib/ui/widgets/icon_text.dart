import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class IconText extends StatelessWidget {
  const IconText({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      textDirection: TextDirection.rtl,
      spacing: smallPadding / 2,
      children: [
        Icon(icon, size: baseFontSize * 1.25, color: secondaryTextColor),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: baseFontSize, color: textColor),
            textDirection: TextDirection.rtl,
          ),
        ),
      ],
    );
  }
}
