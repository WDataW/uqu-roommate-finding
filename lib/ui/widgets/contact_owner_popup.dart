import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
          Row(
            children: [
              Expanded(
                child: IconDoubleText(
                  icon: Icons.phone_outlined,
                  title: 'الجوال',
                  // keeps the number left to right inside Arabic text
                  value:
                      '${String.fromCharCode(0x2066)}$phone${String.fromCharCode(0x2069)}',
                ),
              ),
              _CopyButton(text: phone),
            ],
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

class _CopyButton extends StatefulWidget {
  const _CopyButton({required this.text});

  final String text;

  @override
  State<_CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<_CopyButton> {
  bool _copied = false;
  Timer? _timer;

  Future<void> _copy() async {
    try {
      await Clipboard.setData(ClipboardData(text: widget.text));
    } on PlatformException {
      return;
    }
    if (!mounted) return;

    _timer?.cancel();
    setState(() => _copied = true);
    _timer = Timer(const Duration(seconds: 2), () {
      setState(() => _copied = false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _copy,
      tooltip: _copied ? 'تم النسخ' : 'نسخ الرقم',
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Icon(
          _copied ? Icons.check_rounded : Icons.copy_rounded,
          key: ValueKey(_copied),
          size: 20,
        ),
      ),
    );
  }
}
