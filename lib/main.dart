import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:roommateapp/firebase_options.dart';
import 'package:roommateapp/ui/screens/register_screen.dart';
import 'package:roommateapp/ui/screens/login_screen.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/circled_icon.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/icon_stat.dart';
import 'package:roommateapp/ui/widgets/icon_text.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';
import 'package:roommateapp/ui/widgets/network_image_box.dart';
import 'package:roommateapp/ui/widgets/pill.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MaterialApp(
      theme: ThemeData(fontFamily: 'Tajawal'),
      initialRoute: '/home/testapp',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home/testapp': (context) =>
            AppPage(headingText: "صفحة تطبيق", child: Text("")),
        '/home': (context) => AppPage(headingText: "الرئيسية", child: Text("")),
        // '/home': (context) => MyListingScreen(),
        // '/listings': (context) =>const ListingsSearch(),
        // '/profile': (context) =>const ProfileScreen(),
        '/test': (context) => BasePage(
          headingText: 'الصفحة الأولى',
          child: AppContainer(
            child: Column(
              spacing: 16,
              children: [
                CircledIcon(icon: Icons.home_outlined),
                NetworkImageBox(
                  url: "https://firebasestorage.googleapis.com/v0/b/roommateapp-f0230.firebasestorage.app/o/images%2F1YVMh3R7ZeWvotkKi5L85W3Kkc83%2F0?alt=media&token=080e75bf-9489-49e6-8785-7d81314041a0",
                ),
              ],
            ),
          ),
        ),
      },
    ),
  );
}
