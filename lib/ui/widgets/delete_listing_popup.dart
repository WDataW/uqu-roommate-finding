import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_popup.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

class DeleteListingPopup extends StatelessWidget {
  const DeleteListingPopup({super.key, required this.onConfirm});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return AppPopup(
      heading: 'حذف الإعلان؟',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: smallPadding,
        children: [
          const SecondaryText(text: 'سيُحذف إعلانك ولن يظهر للطلاب.'),
          const SecondaryText(text: 'يمكنك إنشاء إعلان جديد لاحقًا.'),
          const SizedBox(height: smallPadding),
          FullWidthButton.dangerAction(
            text: 'نعم، حذف الإعلان',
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
