
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/listing_service.dart';

import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/circled_icon.dart';
import 'package:roommateapp/ui/widgets/delete_listing_popup.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/my_listing_view.dart';
import 'package:roommateapp/ui/widgets/secondary_heading.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Listing?> _listing;

  @override
  void initState() {
    super.initState();
    _listing = _load();
  }

  Future<Listing?> _load() {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    return userId == null
        ? Future.error(Exception('يجب تسجيل الدخول أولاً'))
        : fetchListing(id: userId);
  }

  // Opens the listing form; reloads if the user saved.
  Future<void> _openForm([Listing? listing]) async {
    final saved = await Navigator.pushNamed(
      context,
      '/home/listing-form',
      arguments: listing,
    );

    if (saved == true && mounted) {
      setState(() {
        _listing = _load();
      });
    }
  }

  // Show delete confirmation popup.
  void _delete(Listing listing) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return DeleteListingPopup(
          onConfirm: () => _confirmDelete(listing),
        );
      },
    );
  }

  // Delete listing only after confirmation.
  Future<void> _confirmDelete(Listing listing) async {
    final error = await deleteListing(id: listing.id);

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    // Refresh the listing state after successful deletion.
    setState(() {
      _listing = Future.value(null);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Listing?>(
      future: _listing,
      builder: (context, snapshot) {
        return AppPage(
          headingText: 'سكني',
          child: _body(snapshot),
        );
      },
    );
  }

  Widget _body(AsyncSnapshot<Listing?> snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(
        child: CircularProgressIndicator(color: primaryColor),
      );
    }

    if (snapshot.hasError) {
      return const Center(
        child: SecondaryText(
          text: 'تعذر تحميل بيانات السكن، حاول مرة أخرى',
        ),
      );
    }

    // User already has a listing.
    final listing = snapshot.data;

    if (listing != null) {
      return MyListingView(
        listing: listing,
        onEdit: () => _openForm(listing),
        onDelete: () => _delete(listing),
      );
    }

    // User does not have a listing.
    return Center(
      child: AppContainer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
  child: CircledIcon(icon: Icons.home_outlined),
),

            const SizedBox(height: mediumSpacing),

            const SecondaryHeading(
              text: 'ليس لديك إعلان بعد',
            ),

            const SizedBox(height: smallPadding),

            const SecondaryText(
              text: 'أضف تفاصيل سكنك للعثور على زميل من طلاب جامعة أم القرى',
            ),

            const SizedBox(height: largePadding),

            FullWidthButton.action(
              text: 'إنشاء إعلان',
              onTap: () => _openForm(),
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
    );
  }
}
