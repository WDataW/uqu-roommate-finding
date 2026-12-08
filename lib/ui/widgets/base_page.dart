import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_heading.dart';
import 'package:roommateapp/ui/widgets/main_heading.dart';

class BasePage extends StatelessWidget {
  final Widget child;
  final String headingText;

  const BasePage({super.key, required this.child, required this.headingText});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xFFF7F8FB),
        body: SafeArea(
          child: DefaultTextStyle(
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.black,
              fontSize: baseFontSize,
              fontFamily: 'Tajawal',
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(mediumPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppHeading(text: headingText),
                    child,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
