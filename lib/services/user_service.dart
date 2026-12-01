import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roommateapp/models/app_user.dart';

Future<String?> createUser(AppUser user) async {
  try {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.id)
        .set(user.toMap());
    return null;
  } on FirebaseException catch (e) {
    return switch (e.code) {
      'permission-denied' => 'ليس لديك صلاحية',
      'unavailable' => 'تحقق من اتصالك بالإنترنت',
      _ => 'تعذر حفظ البيانات',
    };
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<String?> updateUser(AppUser user) async {
  try {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.id)
        .update(user.toMap());
    return null;
  } on FirebaseException catch (e) {
    return switch (e.code) {
      'permission-denied' => 'ليس لديك صلاحية',
      'unavailable' => 'تحقق من اتصالك بالإنترنت',
      _ => 'تعذر حفظ البيانات',
    };
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<AppUser?> fetchUser({required String id}) async {
  final userDoc = await FirebaseFirestore.instance
      .collection('users')
      .doc(id)
      .get();
  return userDoc.exists ? AppUser.fromDoc(doc: userDoc) : null;
}
