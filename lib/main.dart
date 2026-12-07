import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:roommateapp/firebase_options.dart';
import 'package:roommateapp/ui/screens/register_screen.dart';
import 'package:roommateapp/ui/screens/login_screen.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/icon_stat.dart';
import 'package:roommateapp/ui/widgets/icon_text.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';
import 'package:roommateapp/ui/widgets/pill.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MaterialApp(
      theme: ThemeData(fontFamily: 'Tajawal'),
      initialRoute: '/test',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/test': (context) => BasePage(
          headingText: 'الصفحة الأولى',
          child: AppContainer(
            child: Column(
              spacing: 16,
              children: [
                Pill(),
                IconText(icon: Icons.bathtub_outlined, text: "1 دورة مياه"),
                IconText(icon: Icons.ballot_outlined, text: "خالد"),
                IconStat(
                  icon: Icons.people_outline,
                  value: '2',
                  label: "سكان حاليون",
                ),
              ],
            ),
          ),
        ),
      },
    ),
  );
}