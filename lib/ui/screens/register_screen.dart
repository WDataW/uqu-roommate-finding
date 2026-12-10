import 'package:flutter/material.dart';
import 'package:roommateapp/services/alert_service.dart';
import 'package:roommateapp/services/network_invoker.dart';
import 'package:roommateapp/services/auth_service.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/links.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    if (passwordController.text != confirmPasswordController.text) {
      showErrorAlert('كلمتا المرور غير متطابقتين');
      return;
    }

    var succeeded = false;

    await invoke(() async {
      final error = await register(
        emailAddress: emailController.text.trim(),
        password: passwordController.text,
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
      );
      succeeded = error == null;
      return error;
    }, successMessage: 'تم إنشاء الحساب بنجاح');

    if (!succeeded || !mounted) return;

    Navigator.pushNamedAndRemoveUntil(context, '/listings', (route) => false);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BasePage(
      headingText: 'تسجيل جديد',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledInput(
              label: 'الاسم الكامل',
              type: 'name',
              controller: nameController,
            ),

            const SizedBox(height: mediumSpacing),

            LabeledInput(
              label: 'البريد الإلكتروني',
              type: 'emailAddress',
              controller: emailController,
            ),

            const SizedBox(height: mediumSpacing),

            LabeledInput(
              label: 'كلمة المرور',
              type: 'password',
              controller: passwordController,
            ),

            const SizedBox(height: mediumSpacing),

            LabeledInput(
              label: 'تأكيد كلمة المرور',
              type: 'password',
              controller: confirmPasswordController,
            ),

            const SizedBox(height: mediumSpacing),

            LabeledInput(
              label: 'رقم الجوال',
              type: 'phoneNumber',
              controller: phoneController,
            ),

            const SizedBox(height: mediumSpacing),

            FullWidthButton.network(text: 'تسجيل جديد', onTap: _handleRegister),

            const SizedBox(height: smallPadding),

            AuthNavigationLink(
              text: 'لديك حساب بالفعل؟',
              linkText: 'تسجيل الدخول',
              onTap: () {
                Navigator.pushNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
    );
  }
}
