import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_popup.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

class LogoutPopup extends StatelessWidget {
  const LogoutPopup({super.key, required this.onConfirm});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return AppPopup(
      heading: 'تسجيل الخروج؟',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: smallPadding,
        children: [
          const SecondaryText(text: 'يمكنك تسجيل الدخول مجددًا للبحث عن سكن.'),
          const SizedBox(height: smallPadding),
          FullWidthButton.dangerAction(
            text: 'تسجيل الخروج',
            onTap: () {
              Navigator.pop(context);
              onConfirm();
            },
          ),
          FullWidthButton.secondary(
            text: 'إلغاء',
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
