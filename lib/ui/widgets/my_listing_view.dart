import 'package:flutter/material.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/listing_details_body.dart';

/// The owner's view of their own listing: edit/delete buttons + the details.
/// No page wrapper, so it can sit inside HomeScreen's AppPage.
class MyListingView extends StatelessWidget {
  const MyListingView({
    super.key,
    required this.listing,
    required this.onEdit,
    required this.onDelete,
  });

  final Listing listing;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: mediumSpacing,
      children: [
        Row(
          spacing: mediumPadding,
          children: [
            Expanded(
              child: FullWidthButton.action(
                text: 'تعديل الإعلان',
                onTap: onEdit,
              ),
            ),
            Expanded(
              child: FullWidthButton.danger(
                text: 'حذف الإعلان',
                onTap: onDelete,
              ),
            ),
          ],
        ),
        ListingDetailsBody(listing: listing),
      ],
    );
  }
}
