import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roommateapp/models/Listing.dart';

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
    return null;
  } on FirebaseException catch (e) {
    return 'تعذر حذف الإعلان';
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<Listing?> fetchListing({required String id}) async {
  final someListing = await FirebaseFirestore.instance
      .collection('listings')
      .doc(id)
      .get();
  return someListing.exists ? Listing.fromDoc(doc: someListing) : null;
}
