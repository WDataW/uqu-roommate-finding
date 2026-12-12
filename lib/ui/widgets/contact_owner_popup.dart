import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_popup.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/icon_double_text.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

class ContactOwnerPopup extends StatelessWidget {
  const ContactOwnerPopup({super.key, required this.name, required this.phone});

  final String name;
  final String phone;

  @override
  Widget build(BuildContext context) {
    return AppPopup(
      heading: 'تواصل مع صاحب الإعلان',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: mediumSpacing,
        children: [
          const SecondaryText(text: 'أبديت اهتمامك بهذا السكن'),
          IconDoubleText(
            icon: Icons.person_outline,
            title: 'الاسم',
            value: name,
          ),
          IconDoubleText(
            icon: Icons.phone_outlined,
            title: 'الجوال',
            // keeps the number left to right inside Arabic text
            value:
                '${String.fromCharCode(0x2066)}$phone${String.fromCharCode(0x2069)}',
          ),
          FullWidthButton.action(
            text: 'العودة إلى الإعلان',
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
