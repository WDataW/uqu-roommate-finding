import 'package:flutter/material.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/models/listing_extensions.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/base_text.dart';
import 'package:roommateapp/ui/widgets/icon_double_text.dart';
import 'package:roommateapp/ui/widgets/icon_stat.dart';
import 'package:roommateapp/ui/widgets/listing_gallery.dart';
import 'package:roommateapp/ui/widgets/monthely_rent.dart';
import 'package:roommateapp/ui/widgets/pill.dart';
import 'package:roommateapp/ui/widgets/secondary_heading.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

/// Everything the "listing details" and "my listing" screens have in common.
class ListingDetailsBody extends StatelessWidget {
  const ListingDetailsBody({super.key, required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final createdAt = listing.createdAt;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: mediumSpacing,
      children: [
        ListingGallery(userId: listing.id),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            MonthlyRent(price: '${listing.rentShare}'),
            if (listing.furnished) const Pill(),
          ],
        ),
        Column(
          spacing: smallPadding / 2,
          children: [
            SecondaryHeading(text: listing.title),
            if (createdAt != null) SecondaryText(text: _postedAgo(createdAt)),
          ],
        ),
        AppContainer(
          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: IconStat(
                    icon: Icons.bed_outlined,
                    value: '${listing.rooms}',
                    label: 'غرف',
                  ),
                ),
                Expanded(
                  child: IconStat(
                    icon: Icons.bathtub_outlined,
                    value: '${listing.bathrooms}',
                    label: 'حمام',
                  ),
                ),
                Expanded(
                  child: IconStat(
                    icon: Icons.people_outline,
                    value: '${listing.currentRoommates}',
                    label: 'سكان حاليون',
                  ),
                ),
              ],
            ),
          ),
        ),
        AppContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: mediumPadding,
            children: [
              IconDoubleText(
                icon: Icons.location_on_outlined,
                title: 'الموقع',
                value: listing.location,
              ),
              IconDoubleText(
                icon: Icons.account_balance_outlined,
                title: 'قريب من',
                value: listing.branchLabel,
              ),
            ],
          ),
        ),
        Column(
          spacing: smallPadding,
          children: [
            const SecondaryHeading(text: 'عن السكن'),
            AppContainer(child: BaseText(text: listing.description)),
          ],
        ),
      ],
    );
  }
}

String _postedAgo(DateTime createdAt) {
  final days = DateTime.now().difference(createdAt).inDays;
  final text = switch (days) {
    0 => 'اليوم',
    1 => 'أمس',
    2 => 'قبل يومين',
    >= 3 && <= 10 => 'قبل $days أيام',
    _ => 'قبل $days يومًا',
  };
  return 'تم النشر $text';
}
