import 'package:flutter/material.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/nav_bar.dart';

class AppPage extends StatelessWidget {
  const AppPage({super.key, required this.child, required this.headingText});

  final Widget child;
  final String headingText;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BasePage(headingText: headingText, child: child),
      bottomNavigationBar: const NavBar(),
    );
  }
}
