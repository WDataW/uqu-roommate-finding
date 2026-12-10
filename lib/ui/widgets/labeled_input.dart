import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../styles.dart';

class LabeledInput extends StatefulWidget {
  const LabeledInput({
    super.key,
    required this.label,
    required this.type,
    this.controller,
  }) : assert(
         type == 'emailAddress' ||
             type == 'password' ||
             type == 'name' ||
             type == 'phoneNumber',
         'type لازم يكون: emailAddress أو password أو name أو phoneNumber',
       );

  final String label;
  final String type;
  final TextEditingController? controller;

  @override
  State<LabeledInput> createState() => _LabeledInputState();
}

class _LabeledInputState extends State<LabeledInput> {
  bool _obscured = true;

  bool get _isPassword => widget.type == 'password';

  TextInputType get _keyboardType => switch (widget.type) {
    'emailAddress' => TextInputType.emailAddress,
    'password' => TextInputType.visiblePassword,
    'phoneNumber' => TextInputType.phone,
    _ => TextInputType.name,
  };

  IconData get _icon => switch (widget.type) {
    'emailAddress' => Icons.mail_outline,
    'password' => Icons.lock_outline,
    'phoneNumber' => Icons.phone_outlined,
    _ => Icons.person_outline,
  };

  TextDirection? get _textDirection =>
      widget.type == 'name' ? null : TextDirection.ltr;

  List<TextInputFormatter> get _formatters => widget.type == 'phoneNumber'
      ? [FilteringTextInputFormatter.allow(RegExp(r'[0-9+]'))]
      : [];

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
      default:
        return v.length >= 2 ? null : 'الاسم قصير جدًا';
    }
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(mediumRadius),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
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
          validator: _validate,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          cursorColor: primaryColor,
          decoration: InputDecoration(
            filled: true,
            fillColor: containerColor,
            contentPadding: const EdgeInsets.all(mediumPadding),
            prefixIcon: Icon(_icon, color: Colors.grey),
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
