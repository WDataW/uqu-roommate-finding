import 'package:flutter/material.dart';
import 'package:roommateapp/ui/widgets/alert_bar.dart';

// given to MaterialApp so alerts can be shown without a BuildContext
final messengerKey = GlobalKey<ScaffoldMessengerState>();

void showErrorAlert(String message) {
  _show(
    AlertBar.error(message: message, onClose: _close),
    const Duration(seconds: 6),
  );
}

void showSuccessAlert(String message) {
  _show(
    AlertBar.success(message: message, onClose: _close),
    const Duration(seconds: 3),
  );
}

void _close() => messengerKey.currentState?.hideCurrentSnackBar();

void _show(Widget bar, Duration duration) {
  // replace any bar already on screen so they don't queue up
  messengerKey.currentState
    ?..removeCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: bar,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
      ),
    );
}
