import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:roommateapp/services/image_service.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';

Future<void> main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    const MaterialApp(
      home: BasePage(
        headingText: 'الصفحة الأولى',
        child: Text('هلا هلا السلام عليكم'),
      ),
    ),
  );
}
