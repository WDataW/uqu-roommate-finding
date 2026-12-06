import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class AppContainer extends StatelessWidget {
  const AppContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(mediumPadding),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(mediumRadius),
      ),
      child: child,
    );
  }
}
