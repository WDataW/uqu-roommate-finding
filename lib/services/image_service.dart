import 'dart:typed_data';

import 'package:image/image.dart' as img;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

Future<String?> uploadImage({required XFile file, required int slot}) async {
  try {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final imageRef = FirebaseStorage.instance.ref().child(
      'images/$userId/$slot.jpg',
    );

    // resize image to 1920px width and 85% quality for storage efficiency
    final decoded = img.decodeImage(await file.readAsBytes())!;
    final high = resizeImage(image: decoded, width: 1920);

    await imageRef.putData(high, SettableMetadata(contentType: 'image/jpeg'));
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
      .child('images/$userId/$slot.jpg')
      .getDownloadURL();
  return url;
}

Future<String?> uploadThumbnail({required XFile file}) async {
  try {
    final imageVersions = await generateVersions(file);

    final userId = FirebaseAuth.instance.currentUser!.uid;
    await FirebaseStorage
        .instance // upload low res thumbnail
        .ref()
        .child('images/$userId/thumbnail.jpg')
        .putData(
          imageVersions['low']!,
          SettableMetadata(contentType: 'image/jpeg'),
        );
    await FirebaseStorage.instance
        .ref()
        .child('images/$userId/0.jpg') // slot 0 is reserved for thumbnail
        .putData(
          imageVersions['high']!,
          SettableMetadata(contentType: 'image/jpeg'),
        ); // upload high res thumbnail as a normal image

    return null; // success
  } on FirebaseException catch (e) {
    if (e.code == 'unauthorized') {
      return 'يجب تسجيل الدخول أولاً';
    }
    return 'تعذر رفع الصورة';
  } catch (_) {
    return 'حدث خطأ، حاول مرة أخرى';
  }
}

// a thumbnail has 2 versions. low res for browsing and high res for viewing
Future<Map<String, Uint8List>> generateVersions(XFile file) async {
  final decoded = img.decodeImage(await file.readAsBytes())!;

  final high = resizeImage(image: decoded, width: 1920);
  final low = resizeImage(image: decoded, width: 400);
  return {'high': high, 'low': low};
}

Uint8List resizeImage({required img.Image image, required int width}) {
  final newRes = img.copyResize(
    image,
    width: image.width > width ? width : image.width,
  );
  return Uint8List.fromList(img.encodeJpg(newRes, quality: 85));
}

Future<String?> fetchThumbnailUrl({required String userId}) async {
  final url = await FirebaseStorage.instance
      .ref()
      .child('images/$userId/thumbnail.jpg')
      .getDownloadURL();
  return url;
}

Future<void> deleteImages({required String userId}) async {
  final folder = FirebaseStorage.instance.ref().child('images/$userId');
  final result = await folder.listAll();
  for (final item in result.items) {
    await item.delete();
  }
}