import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

/// A label with a dropdown under it, styled like LabeledInput.
/// [items] maps each value to the text shown for it.
class LabeledDropdown extends StatelessWidget {
  const LabeledDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.hint,
  });

  final String label;
  final Map<String, String> items;
  final String? value;
  final ValueChanged<String?> onChanged;
  final String? hint;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(mediumRadius),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: smallPadding,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: baseFontSize,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        DropdownButtonFormField<String>(
          // rebuild when the value is reset from outside (e.g. gender changed)
          key: ValueKey(value),
          initialValue: items.containsKey(value) ? value : null,
          items: [
            for (final entry in items.entries)
              DropdownMenuItem(value: entry.key, child: Text(entry.value)),
          ],
          onChanged: onChanged,
          validator: (v) => v == null ? 'هذا الحقل مطلوب' : null,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          hint: hint == null
              ? null
              : Text(hint!, style: const TextStyle(color: secondaryTextColor)),
          style: const TextStyle(
            fontSize: baseFontSize,
            color: textColor,
            fontFamily: 'Tajawal',
          ),
          dropdownColor: containerColor,
          borderRadius: BorderRadius.circular(mediumRadius),
          decoration: InputDecoration(
            filled: true,
            fillColor: containerColor,
            contentPadding: const EdgeInsets.all(mediumPadding),
            enabledBorder: _border(borderColor),
            focusedBorder: _border(primaryColor),
            errorBorder: _border(Colors.red),
            focusedErrorBorder: _border(Colors.red),
          ),
        ),
      ],
    );
  }
}
