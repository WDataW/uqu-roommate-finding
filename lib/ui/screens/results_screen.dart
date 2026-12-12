import 'package:flutter/material.dart';
import 'package:roommateapp/models/branches.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/listing_service.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_page.dart';
import 'package:roommateapp/ui/widgets/listing_card.dart';
import 'package:roommateapp/ui/widgets/secondary_text.dart';

typedef ListingsFetcher = Future<List<Listing>> Function({
  required String gender,
  required String branch,
});

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({
    super.key,
    this.onFetch = fetchListings,
    this.fetchImage,
  });

  final ListingsFetcher onFetch;
  final Future<String?> Function(String userId)? fetchImage;

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  String? _gender;
  String? _branch;
  Future<List<Listing>>? _listings;

  void _open(Listing listing) => Navigator.pushNamed(
    context,
    '/listing?id=${listing.id}',
    arguments: listing,
  );
  // reads ?gender=...&branch=... from the route once
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_listings != null) return;

    final route = ModalRoute.of(context)?.settings.name ?? '';
    final params = Uri.parse(route).queryParameters;
    _gender = params['gender'];
    _branch = params['branch'];

    if (_gender != null && _branch != null) {
      _listings = widget.onFetch(gender: _gender!, branch: _branch!);
    }
  }

  String get _subtitle {
    final branchName = branches[_gender]?[_branch] ?? '';
    final genderName = _gender == 'female' ? 'إناث' : 'ذكور';
    return '$branchName - $genderName';
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      headingText: 'نتائج البحث',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: mediumSpacing,
        children: [
          if (_listings == null)
            const SecondaryText(text: 'لم يتم تحديد الفئة أو الفرع')
          else ...[
            SecondaryText(text: _subtitle),
            FutureBuilder<List<Listing>>(
              future: _listings,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CircularProgressIndicator(color: primaryColor),
                  );
                }
                if (snapshot.hasError) {
                  return const SecondaryText(
                    text: 'تعذر تحميل الإعلانات، حاول مرة أخرى',
                  );
                }
                final listings = snapshot.data!;
                if (listings.isEmpty) {
                  return const SecondaryText(text: 'لا توجد إعلانات حالياً');
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: mediumSpacing,
                  children: [
                    for (final listing in listings)
                      widget.fetchImage == null
                          ? ListingCard(
                              listing: listing,
                              onTap: () => _open(listing),
                            )
                          : ListingCard(
                              listing: listing,
                              fetchImage: widget.fetchImage!,
                              onTap: () => _open(listing),
                            ),
                  ],
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
