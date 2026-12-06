import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class Pill extends StatelessWidget {
  const Pill({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: 1,
      heightFactor: 1,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: mediumPadding,
          vertical: smallPadding / 2,
        ),
        decoration: BoxDecoration(
          color: pillColor,
          borderRadius: BorderRadius.circular(largeRadius),
        ),
        child: const Text(
          'مفروش',
          style: TextStyle(fontSize: baseFontSize, color: primaryColor),
        ),
      ),
    );
  }
}
