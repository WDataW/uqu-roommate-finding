

import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class IconStat extends StatelessWidget {
  const IconStat({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: smallPadding / 2,
      children: [
        Icon(icon, size: baseFontSize * 1.5, color: primaryColor),
        Text(
          value,
          style: const TextStyle(
            fontSize: baseFontSize,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: baseFontSize * 0.75,
            color: secondaryTextColor,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
