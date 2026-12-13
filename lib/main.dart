import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:roommateapp/firebase_options.dart';
import 'package:roommateapp/services/alert_service.dart';
import 'package:roommateapp/ui/screens/home_screen.dart';
import 'package:roommateapp/ui/screens/listing_details_screen.dart';
import 'package:roommateapp/ui/screens/listing_form_screen.dart';
import 'package:roommateapp/ui/screens/register_screen.dart';
import 'package:roommateapp/ui/screens/login_screen.dart';
import 'package:roommateapp/ui/screens/results_screen.dart';
import 'package:roommateapp/ui/screens/search_screen.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/circled_icon.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/gender_selector.dart';
import 'package:roommateapp/ui/widgets/icon_double_text.dart';
import 'package:roommateapp/ui/widgets/icon_stat.dart';
import 'package:roommateapp/ui/widgets/icon_text.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';
import 'package:roommateapp/ui/widgets/monthely_rent.dart';
import 'package:roommateapp/ui/widgets/network_image_box.dart';
import 'package:roommateapp/ui/widgets/pill.dart';
import 'package:roommateapp/ui/screens/profile_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MaterialApp(
      scaffoldMessengerKey: messengerKey,
      theme: ThemeData(fontFamily: 'Tajawal'),
      initialRoute: '/login',
      // routes with query params like /listings/results?gender=...&branch=...
      // or /listing?id=...
      onGenerateRoute: (settings) {
        final path = Uri.parse(settings.name ?? '').path;
        if (path == '/listings/results') {
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => const ResultsScreen(),
          );
        }
        if (path == '/listing') {
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => const ListingDetailsScreen(),
          );
        }
        return null;
      },
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => HomeScreen(),
        // pass a Listing as the argument to edit it, nothing to create one
        '/home/listing-form': (context) => const ListingFormScreen(),
        '/listings': (context) => const SearchScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/test': (context) => BasePage(
          headingText: 'الصفحة الأولى',
          child: Column(
            spacing: 16,
            children: [
              IconDoubleText(
                icon: Icons.location_on_outlined,
                title: 'الموقع',
                value: 'العزيزية',
              ),
              MonthlyRent(price: '550'),
              GenderSelector(
                selectedGender: 'ذكور',
                onChanged: (context) => {print("hello")},
              ),
            ],
          ),
        ),
      },
    ),
  );
}
