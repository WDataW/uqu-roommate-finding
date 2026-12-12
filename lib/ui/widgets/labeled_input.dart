import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../styles.dart';

const _types = [
  'emailAddress',
  'password',
  'name',
  'phoneNumber',
  'text',
  'number',
  'multiline',
];

class LabeledInput extends StatefulWidget {
  const LabeledInput({
    super.key,
    required this.label,
    required this.type,
    this.controller,
    this.hint,
  }) : assert(
         type == 'emailAddress' ||
             type == 'password' ||
             type == 'name' ||
             type == 'phoneNumber' ||
             type == 'text' ||
             type == 'number' ||
             type == 'multiline',
         'type لازم يكون واحد من: $_types',
       );

  final String label;
  final String type;
  final TextEditingController? controller;
  final String? hint;

  @override
  State<LabeledInput> createState() => _LabeledInputState();
}

class _LabeledInputState extends State<LabeledInput> {
  bool _obscured = true;

  bool get _isPassword => widget.type == 'password';
  bool get _isMultiline => widget.type == 'multiline';

  TextInputType get _keyboardType => switch (widget.type) {
    'emailAddress' => TextInputType.emailAddress,
    'password' => TextInputType.visiblePassword,
    'phoneNumber' => TextInputType.phone,
    'number' => TextInputType.number,
    'multiline' => TextInputType.multiline,
    'text' => TextInputType.text,
    _ => TextInputType.name,
  };

  // the new form types (text, number, multiline) have no icon
  IconData? get _icon => switch (widget.type) {
    'emailAddress' => Icons.mail_outline,
    'password' => Icons.lock_outline,
    'phoneNumber' => Icons.phone_outlined,
    'name' => Icons.person_outline,
    _ => null,
  };

  TextDirection? get _textDirection => switch (widget.type) {
    'emailAddress' || 'password' || 'phoneNumber' => TextDirection.ltr,
    _ => null,
  };

  List<TextInputFormatter> get _formatters => switch (widget.type) {
    'phoneNumber' => [FilteringTextInputFormatter.allow(RegExp(r'[0-9+]'))],
    'number' => [FilteringTextInputFormatter.digitsOnly],
    _ => [],
  };

  String? _validate(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'هذا الحقل مطلوب';
    switch (widget.type) {
      case 'emailAddress':
        return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)
            ? null
            : 'البريد الإلكتروني غير صالح';
      case 'password':
        return v.length >= 8 ? null : 'كلمة المرور 8 أحرف على الأقل';
      case 'phoneNumber':
        return v.length >= 10 ? null : 'رقم الجوال غير صالح';
      case 'name':
        return v.length >= 2 ? null : 'الاسم قصير جدًا';
      case 'number':
        return int.tryParse(v) == null ? 'أدخل رقمًا صحيحًا' : null;
      default:
        return null;
    }
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(mediumRadius),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    final icon = _icon;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: baseFontSize,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        const SizedBox(height: smallPadding),
        TextFormField(
          controller: widget.controller,
          keyboardType: _keyboardType,
          textDirection: _textDirection,
          textAlign: _isPassword || widget.type == 'emailAddress'
              ? TextAlign.left
              : TextAlign.start,
          inputFormatters: _formatters,
          obscureText: _isPassword && _obscured,
          minLines: _isMultiline ? 3 : 1,
          maxLines: _isMultiline ? 6 : 1,
          validator: _validate,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          cursorColor: primaryColor,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(color: secondaryTextColor),
            filled: true,
            fillColor: containerColor,
            contentPadding: const EdgeInsets.all(mediumPadding),
            prefixIcon: icon == null ? null : Icon(icon, color: Colors.grey),
            suffixIcon: _isPassword
                ? IconButton(
                    icon: Icon(
                      _obscured
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Colors.grey,
                    ),
                    onPressed: () => setState(() => _obscured = !_obscured),
                  )
                : null,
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
