import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class AlertBar extends StatelessWidget {
  const AlertBar.error({
    super.key,
    required this.message,
    required this.onClose,
    this.title = 'حدث خطأ',
  }) : _background = errorBackgroundColor,
       _border = errorBorderColor,
       _foreground = errorTextColor,
       _icon = Icons.warning_amber_rounded;

  const AlertBar.success({
    super.key,
    required this.message,
    required this.onClose,
    this.title = 'تم بنجاح',
  }) : _background = successBackgroundColor,
       _border = successBorderColor,
       _foreground = successTextColor,
       _icon = Icons.check_circle_outline;

  final String title;
  final String message;
  final VoidCallback onClose;
  final Color _background;
  final Color _border;
  final Color _foreground;
  final IconData _icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 88),
      padding: const EdgeInsets.all(mediumPadding),
      decoration: BoxDecoration(
        color: _background,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(mediumRadius),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: smallPadding,
        children: [
          Icon(_icon, color: _foreground),
          Expanded(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: smallPadding,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: baseFontSize,
                      fontWeight: FontWeight.bold,
                      color: _foreground,
                    ),
                  ),
                  Text(
                    message,
                    style: TextStyle(fontSize: 14, color: _foreground),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: onClose,
            icon: Icon(Icons.close, size: 20, color: _foreground),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            tooltip: 'إغلاق',
          ),
        ],
      ),
    );
  }
}
