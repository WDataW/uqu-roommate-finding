import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:roommateapp/services/image_service.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MaterialApp(home: TestPage()));
}

class TestPage extends StatelessWidget {
  const TestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          child: const Text('Pick & upload'),
          onPressed: () async {
            final file = await ImagePicker().pickImage(
              source: ImageSource.gallery,
            );
            if (file == null) return;

            final error = await uploadImage(file: file, slot: 0);

            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(error ?? 'Uploaded')));
          },
        ),
      ),
    );
  }
}
