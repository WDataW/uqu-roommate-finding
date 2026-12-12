
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:roommateapp/ui/styles.dart';

class FullWidthButton extends StatefulWidget {
  const FullWidthButton.action({
    super.key,
    required this.text,
    required this.onTap,
  }) : _isSecondary = false,
       _isNetwork = false,
       _isDanger = false;

  const FullWidthButton.secondary({
    super.key,
    required this.text,
    required this.onTap,
  }) : _isSecondary = true,
       _isNetwork = false,
       _isDanger = false;

  const FullWidthButton.danger({
    super.key,
    required this.text,
    required this.onTap,
  }) : _isSecondary = true,
       _isNetwork = false,
       _isDanger = true;

  const FullWidthButton.dangerAction({
    super.key,
    required this.text,
    required this.onTap,
  }) : _isSecondary = false,
       _isNetwork = false,
       _isDanger = true;

  const FullWidthButton.network({
    super.key,
    required this.text,
    required Future<void> Function()? this.onTap,
  }) : _isSecondary = false,
       _isNetwork = true,
       _isDanger = false;

  final String text;
  final FutureOr<void> Function()? onTap;
  final bool _isSecondary;
  final bool _isNetwork;
  final bool _isDanger;

  @override
  State<FullWidthButton> createState() => _FullWidthButtonState();
}

class _FullWidthButtonState extends State<FullWidthButton> {
  bool _loading = false;

  Future<void> _handleTap() async {
    if (!widget._isNetwork) {
      await widget.onTap!();
      return;
    }

    if (_loading) return;

    setState(() => _loading = true);

    try {
      await widget.onTap!();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final background = widget._isSecondary
        ? containerColor
        : widget._isDanger
            ? dangerColor
            : primaryColor;

    final foreground = !widget._isSecondary
        ? containerColor
        : widget._isDanger
            ? dangerColor
            : Colors.black;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          padding: const EdgeInsets.all(mediumPadding),
          disabledBackgroundColor: _loading ? background : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(smallRadius),
          ),
        ),
        onPressed: widget.onTap == null || _loading
            ? null
            : _handleTap,
        child: _loading
            ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: foreground,
                ),
              )
            : Text(
                widget.text,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: baseFontSize,
                ),
              ),
      ),
    );
  }
}
