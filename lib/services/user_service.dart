import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:roommateapp/models/AppUser.dart';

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
