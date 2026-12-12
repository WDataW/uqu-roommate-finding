import 'package:roommateapp/models/branches.dart';
import 'package:roommateapp/models/listing.dart';

/// Display helpers shared by the listing screens.
extension ListingDisplay on Listing {
  /// e.g. "فرع العابدية"
  String get branchLabel {
    final name = branches[gender]?[branch] ?? branch;
    return 'فرع ${name.split(' - ').last}';
  }

  /// Listings have no title field, so it is derived from the location.
  String get title => 'شقة مشتركة في $location';
}
