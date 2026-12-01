import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class BasePage extends StatelessWidget {
  final Widget child;
  const BasePage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: DefaultTextStyle(
          style: TextStyle(
            color: Colors.black,
            fontSize: baseFontSize,
            fontFamily: 'Tajawal',
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 16),

            child: child,
          ),
        ),
      ),
      backgroundColor: Color(0xFFF7F8FB),
    );
  }
}
