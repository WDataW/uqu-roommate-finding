
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/listing_service.dart';

import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/circled_icon.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/secondary_heading.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<Listing?> _listing;

  @override
  void initState() {
    super.initState();

    final userId = FirebaseAuth.instance.currentUser?.uid;

    _listing = userId == null
        ? Future.error(Exception('يجب تسجيل الدخول أولاً'))
        : fetchListing(id: userId);
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      headingText: 'سكني',
      child: FutureBuilder<Listing?>(
        future: _listing,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Expanded(
              child: Center(
                child: CircularProgressIndicator(
                  color: primaryColor,
                ),
              ),
            );
          }

          if (snapshot.hasError) {
            return const Expanded(
              child: Center(
                child: SecondaryText(
                  text: 'تعذر تحميل بيانات السكن، حاول مرة أخرى',
                ),
              ),
            );
          }

          // User already has a listing
          if (snapshot.data != null) {
            // TODO: Render the user's existing listing.

            return const Expanded(child: SizedBox.shrink());
          }

          // User does not have a listing
          return Expanded(
            child: Center(
              child: AppContainer(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: CircledIcon(
                        icon: Icons.home_outlined,
                      ),
                    ),

                    const SizedBox(height: mediumSpacing),

                    const SecondaryHeading(
                      text: 'ليس لديك إعلان بعد',
                    ),

                    const SizedBox(height: smallPadding),

                    const SecondaryText(
                      text:
                          'أضف تفاصيل سكنك للعثور على زميل من طلاب جامعة أم القرى',
                    ),

                    const SizedBox(height: largePadding),

                    FullWidthButton.action(
                      text: 'إنشاء إعلان',
                      onTap: () {
                        // TODO: Navigate to the create listing screen.
                      },
                    ),

                    const SizedBox(height: smallPadding),

                    const Text(
                      'إعلان واحد لكل مستخدم',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: secondaryTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}