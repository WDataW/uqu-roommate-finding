import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:roommateapp/firebase_options.dart';
import 'package:roommateapp/services/alert_service.dart';
import 'package:roommateapp/services/auth_gate.dart';
import 'package:roommateapp/ui/screens/home_screen.dart';
import 'package:roommateapp/ui/screens/listing_details_screen.dart';
import 'package:roommateapp/ui/screens/listing_form_screen.dart';
import 'package:roommateapp/ui/screens/register_screen.dart';
import 'package:roommateapp/ui/screens/login_screen.dart';
import 'package:roommateapp/ui/screens/results_screen.dart';
import 'package:roommateapp/ui/screens/search_screen.dart';
import 'package:roommateapp/ui/screens/profile_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MaterialApp(
      scaffoldMessengerKey: messengerKey,
      theme: ThemeData(fontFamily: 'Tajawal'),
      initialRoute: '/',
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
        '/': (context) => AuthGate(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => HomeScreen(),
        // pass a Listing as the argument to edit it, nothing to create one
        '/home/listing-form': (context) => const ListingFormScreen(),
        '/listings': (context) => const SearchScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    ),
  );
}
