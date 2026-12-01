import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:roommateapp/services/image_service.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // final imageUrl = await fetchImageUrl(
  //   userId: FirebaseAuth.instance.currentUser!.uid,
  //   slot: 0,
  // );
  // print(imageUrl);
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

            final error = await uploadThumbnail(file: file);

            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(error ?? 'Uploaded')));
          },
        ),
      ),
    );
  }
}
