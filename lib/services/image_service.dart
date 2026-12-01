import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

Future<String?> uploadImage({required XFile file, required int slot}) async {
  try {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final imageRef = FirebaseStorage.instance.ref().child(
      'images/$userId/$slot',
    );
    // Upload raw data.
    final imageBytes = await file.readAsBytes();
    await imageRef.putData(imageBytes);
    return null;
  } on FirebaseException catch (e) {
    if (e.code == 'unauthorized') return 'يجب تسجيل الدخول أولاً';
    return 'تعذر رفع الصورة';
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

Future<String?> fetchImageUrl({
  required String userId,
  required int slot,
}) async {
  final url = await FirebaseStorage.instance
      .ref()
      .child('images/$userId/$slot')
      .getDownloadURL();
  return url;
}
