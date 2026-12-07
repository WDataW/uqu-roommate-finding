
import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class LocationInfo extends StatelessWidget {
  const LocationInfo({
    super.key,
    required this.location,
  });

  final String location;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      textDirection: TextDirection.rtl,
      children: [
        const Icon(
          Icons.location_on_outlined,
          color: primaryColor,
          size: 38,
        ),
        const SizedBox(width: 12),
        const Text(
          'الموقع',
          style: TextStyle(
            fontSize: 24,
            color: secondaryTextColor,
          ),
        ),
        const SizedBox(width: 20),
        Text(
          location,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ],
    );
  }
}
