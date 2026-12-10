import 'package:flutter/material.dart';
import 'package:roommateapp/services/network_invoker.dart';
import 'package:roommateapp/services/auth_service.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';
import 'package:roommateapp/ui/widgets/links.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.onLogIn = logIn});

  final Future<String?> Function(String emailAddress, String password) onLogIn;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    var succeeded = false;

    await invoke(() async {
      final error = await widget.onLogIn(
        _emailController.text.trim(),
        _passwordController.text,
      );
      succeeded = error == null;
      return error;
    }, successMessage: 'تم تسجيل الدخول بنجاح');

    if (!succeeded || !mounted) return;

    Navigator.pushNamedAndRemoveUntil(context, '/listings', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      headingText: 'تسجيل الدخول',
      child: Form(
        key: _formKey,
        child: Column(
          spacing: mediumSpacing,
          children: [
            LabeledInput(
              label: 'البريد الإلكتروني',
              type: 'emailAddress',
              controller: _emailController,
            ),
            LabeledInput(
              label: 'كلمة المرور',
              type: 'password',
              controller: _passwordController,
            ),
            FullWidthButton.network(text: 'تسجيل الدخول', onTap: _submit),
            AuthNavigationLink(
              text: 'ليس لديك حساب؟',
              linkText: 'إنشاء حساب جديد',
              onTap: () {
                Navigator.pushNamed(context, '/register');
              },
            ),
          ],
        ),
      ),
    );
  }
}
