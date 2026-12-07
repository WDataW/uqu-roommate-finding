import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:roommateapp/firebase_options.dart';
import 'package:roommateapp/ui/screens/register_screen.dart';
import 'package:roommateapp/ui/screens/login_screen.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MaterialApp(
      theme: ThemeData(fontFamily: 'Tajawal'),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/test': (context) => BasePage(
          headingText: 'الصفحة الأولى',
          child: Column(
            spacing: 16,
            children: [
              LabeledInput(label: 'كلمة السر', type: 'password'),
              LabeledInput(label: 'البريد الإلكتروني', type: 'emailAddress'),
              FullWidthButton.network(
                text: 'تسجيل الدخول',
                onTap: () async => print('hello'),
              ),
            ],
          ),
        ),
      },
    ),
  );
}