import 'package:flutter/material.dart';
import 'package:roommateapp/ui/widgets/main_heading.dart';

class AppHeading extends StatelessWidget {
  const AppHeading({super.key, required this.text});
  final String text;
  static const baseRoutes = {
    '/profile',
    '/listings',
    '/home',
    '/login',
    '/register',
  };
  @override
  Widget build(BuildContext context) {
    final showBack = !baseRoutes.contains(
      ModalRoute.of(context)?.settings.name,
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Stack(
        alignment: Alignment.center,
        children: [
          MainHeading(text: text),
          if (showBack)
            Positioned(
              right: 0,
              child: IconButton(
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(
                  Icons.arrow_forward,
                  textDirection: TextDirection.ltr,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
