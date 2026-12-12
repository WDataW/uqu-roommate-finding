import 'package:flutter/material.dart';
import 'package:roommateapp/models/branches.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/image_service.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/icon_double_text.dart';
import 'package:roommateapp/ui/widgets/icon_text.dart';
import 'package:roommateapp/ui/widgets/monthely_rent.dart';
import 'package:roommateapp/ui/widgets/network_image_box.dart';
import 'package:roommateapp/ui/widgets/pill.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

Future<String?> _fetchThumbnail(String userId) =>
    fetchThumbnailUrl(userId: userId);

class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    this.fetchImage = _fetchThumbnail,
    this.onTap,
  });

  final Listing listing;
  final Future<String?> Function(String userId) fetchImage;
  final VoidCallback? onTap;

  String get _branchName {
    final name = branches[listing.gender]?[listing.branch] ?? listing.branch;
    return 'فرع ${name.split(' - ').last}';
  }

  @override
  Widget build(BuildContext context) {
    final date = listing.createdAt;
    return GestureDetector(
      onTap: onTap,
      child: AppContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: mediumPadding,
          children: [
            FutureBuilder<String?>(
              future: fetchImage(listing.id),
              builder: (context, snapshot) {
                final url = snapshot.data;
                if (url != null) return NetworkImageBox(url: url);
                return _ImagePlaceholder(
                  loading: snapshot.connectionState == ConnectionState.waiting,
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MonthlyRent(price: '${listing.rentShare}'),
                if (listing.furnished) const Pill(),
              ],
            ),
            Wrap(
              spacing: mediumPadding,
              children: [
                IconText(
                  icon: Icons.bed_outlined,
                  text:
                      '${listing.rooms} ${listing.rooms == 1 ? 'غرفة' : 'غرف'}',
                ),
                IconText(
                  icon: Icons.bathtub_outlined,
                  text:
                      '${listing.bathrooms} ${listing.bathrooms == 1 ? 'حمام' : 'حمامات'}',
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: smallPadding,
              children: [
                IconDoubleText(
                  icon: Icons.location_on_outlined,
                  title: 'الموقع',
                  value: listing.location,
                ),
                IconDoubleText(
                  icon: Icons.account_balance_outlined,
                  title: 'قريب من',
                  value: _branchName,
                ),
              ],
            ),
            if (date != null)
              SecondaryText(text: '${date.year}/${date.month}/${date.day}'),
          ],
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({required this.loading});

  final bool loading;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(mediumRadius),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: ColoredBox(
          color: borderColor,
          child: Center(
            child: loading
                ? const CircularProgressIndicator(color: primaryColor)
                : const Icon(Icons.image_outlined, color: secondaryTextColor),
          ),
        ),
      ),
    );
  }
}
