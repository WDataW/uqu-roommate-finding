import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:roommateapp/firebase_options.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/auth_service.dart';
import 'package:roommateapp/services/listing_service.dart';
import 'package:roommateapp/services/user_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // must come first
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // final userid = FirebaseAuth.instance.currentUser!.uid;
  // final listing = Listing(
  //   id: FirebaseAuth.instance.currentUser!.uid,
  //   gender: 'male',
  //   branch: 'abidiyah',
  //   location: 'العوالي',
  //   description: 'شقة قريبة من الجامعة',
  //   thumbnailUrl: '',
  //   imageUrls: [],
  //   rentShare: 800,
  //   rooms: 3,
  //   bathrooms: 2,
  //   currentRoommates: 1,
  //   furnished: true,
  // );
  // await createListing(listing: listing);
  // final listings = await fetchListings(gender: 'male', branch: 'abidiyah');
  // print(listings);

  final user = await fetchUser(id: 'b5pnLXddNrSowF9AX5bD5gDF9qH2');
  print(user);
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
