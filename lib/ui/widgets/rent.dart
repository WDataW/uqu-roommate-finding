
import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class MonthlyRent extends StatelessWidget {
  const MonthlyRent({
    super.key,
    required this.price,
  });

  final String price;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      textDirection: TextDirection.rtl,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          price,
          style: const TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'ريال / شهرياً',
          style: TextStyle(
            fontSize: 32,
            color: secondaryTextColor,
          ),
        ),
      ],
    );
  }
}
