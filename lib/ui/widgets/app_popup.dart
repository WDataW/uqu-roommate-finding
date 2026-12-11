import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/secondary_heading.dart';

// opens any popup on top of the current screen
Future<T?> showAppPopup<T>(BuildContext context, Widget popup) {
  return showDialog<T>(context: context, builder: (_) => popup);
}

class AppPopup extends StatelessWidget {
  const AppPopup({super.key, required this.heading, required this.child});

  final String heading;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.all(mediumPadding),
        child: AppContainer(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: mediumSpacing,
            children: [
              Row(
                children: [
                  Expanded(child: SecondaryHeading(text: heading)),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: secondaryTextColor),
                  ),
                ],
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
