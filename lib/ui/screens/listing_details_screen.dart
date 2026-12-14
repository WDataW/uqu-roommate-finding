
import 'package:flutter/material.dart';

import 'package:roommateapp/models/app_user.dart';
import 'package:roommateapp/models/listing.dart';

import 'package:roommateapp/services/listing_service.dart';
import 'package:roommateapp/services/user_service.dart';

import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/base_page.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/listing_details_body.dart';
import 'package:roommateapp/ui/widgets/contact_owner_popup.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

/// "تفاصيل السكن" — someone else's listing, viewed by a seeker.
class ListingDetailsScreen extends StatefulWidget {
  const ListingDetailsScreen({
    super.key,
    this.onFetch = fetchListing,
  });

  final Future<Listing?> Function({required String id}) onFetch;

  @override
  State<ListingDetailsScreen> createState() =>
      _ListingDetailsScreenState();
}

class _ListingDetailsScreenState extends State<ListingDetailsScreen> {
  Future<Listing?>? _listing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_listing != null) return;

    final route = ModalRoute.of(context);
    final passed = route?.settings.arguments;

    if (passed is Listing) {
      _listing = Future.value(passed);
      return;
    }

    final id = Uri.parse(
      route?.settings.name ?? '',
    ).queryParameters['id'];

    if (id != null) {
      _listing = widget.onFetch(id: id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BasePage(
        headingText: 'تفاصيل السكن',
        child: _listing == null
            ? const SecondaryText(text: 'الإعلان غير موجود')
            : FutureBuilder<Listing?>(
                future: _listing,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: primaryColor,
                      ),
                    );
                  }

                  final listing = snapshot.data;

                  if (listing == null) {
                    return const SecondaryText(
                      text: 'الإعلان غير موجود',
                    );
                  }

                  return _Content(listing: listing);
                },
              ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.listing});

  final Listing listing;

  // Fetch the owner's real contact information.
  Future<void> _showContactOwner(BuildContext context) async {
    try {
      final AppUser? owner = await fetchUser(id: listing.id);

      if (!context.mounted) return;

      if (owner == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر العثور على بيانات صاحب الإعلان'),
          ),
        );
        return;
      }

      showDialog(
        context: context,
        builder: (dialogContext) {
          return ContactOwnerPopup(
            name: owner.name,
            phone: owner.phone,
          );
        },
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تعذر تحميل بيانات التواصل، حاول مرة أخرى'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: mediumSpacing,
      children: [
        ListingDetailsBody(listing: listing),

        Column(
          spacing: smallPadding,
          children: [
            FullWidthButton.action(
              text: 'إبداء الاهتمام',
              onTap: () => _showContactOwner(context),
            ),

            const Text(
              'أبدِ اهتمامك لعرض بيانات التواصل مع صاحب الإعلان',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: baseFontSize * 0.875,
                color: secondaryTextColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}