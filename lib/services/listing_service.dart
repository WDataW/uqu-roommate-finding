import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/image_service.dart';

Future<String?> createListing({required Listing listing}) async {
  try {
    final existingListing = await FirebaseFirestore.instance
        .collection('listings')
        .doc(listing.id)
        .get();
    if (existingListing.exists) return 'لديك إعلان بالفعل';
    await FirebaseFirestore.instance.collection('listings').doc(listing.id).set(
      {...listing.toMap(), 'createdAt': FieldValue.serverTimestamp()},
    );
    return null;
  } on FirebaseException catch (e) {
    return switch (e.code) {
      'permission-denied' => 'ليس لديك صلاحية',
      'unavailable' => 'تحقق من اتصالك بالإنترنت',
      _ => 'تعذر حفظ الإعلان',
    };
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<String?> updateListing({required Listing listing}) async {
  try {
    await FirebaseFirestore.instance
        .collection('listings')
        .doc(listing.id)
        .update(listing.toMap());
    return null;
  } on FirebaseException catch (e) {
    return switch (e.code) {
      'permission-denied' => 'ليس لديك صلاحية',
      'not-found' => 'الإعلان غير موجود',
      'unavailable' => 'تحقق من اتصالك بالإنترنت',
      _ => 'تعذر تعديل الإعلان',
    };
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<String?> deleteListing({required String id}) async {
  try {
    await FirebaseFirestore.instance.collection('listings').doc(id).delete();
    deleteImages(userId: id); // the listing ID is the owner's user ID
    return null;
  } on FirebaseException catch (e) {
    return 'تعذر حذف الإعلان';
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<Listing?> fetchListing({required String id}) async {
  final listingDoc = await FirebaseFirestore.instance
      .collection('listings')
      .doc(id)
      .get();
  return listingDoc.exists ? Listing.fromDoc(doc: listingDoc) : null;
}

Future<List<Listing>> fetchListings({
  required String gender,
  required String branch,
}) async {
  final listingSnapshot = await FirebaseFirestore.instance
      .collection('listings')
      .where('gender', isEqualTo: gender)
      .where('branch', isEqualTo: branch)
      .orderBy('createdAt', descending: true)
      .limit(20)
      .get();

  final listings = <Listing>[];
  for (final doc in listingSnapshot.docs) {
    listings.add(Listing.fromDoc(doc: doc));
  }
  return listings;
}
