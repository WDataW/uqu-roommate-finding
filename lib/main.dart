import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:roommateapp/firebase_options.dart';
import 'package:roommateapp/screens/register_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegisterScreen(),
    ),
  );
}