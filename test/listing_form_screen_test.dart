import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/services/alert_service.dart';
import 'package:roommateapp/ui/screens/listing_form_screen.dart';

// a real (tiny) image so Image.memory can show it
XFile fakeImage(String name, {int width = 2}) => XFile.fromData(
  Uint8List.fromList(img.encodePng(img.Image(width: width, height: 2))),
  path: name,
);

final existing = Listing(
  id: 'user1',
  gender: 'male',
  branch: 'abidiyah',
  location: 'مكة المكرمة، حي النسيم',
  description: 'شقة مفروشة',
  rentShare: 500,
  rooms: 2,
  bathrooms: 1,
  currentRoommates: 2,
  furnished: true,
  createdAt: DateTime(2026, 8, 12),
);

class Fakes {
  final singlePicks = <XFile?>[];
  final multiPicks = <List<XFile>>[];
  final limits = <int>[];
  final uploads = <String>[];
  Listing? created, updated;
  List<String?> existingUrls = List.filled(6, null);
  String? createError;

  Future<XFile?> pickImage() async => singlePicks.removeAt(0);
  Future<List<XFile>> pickImages(int limit) async {
    limits.add(limit);
    return multiPicks.removeAt(0);
  }
}

Object? popped;

Future<Fakes> openForm(WidgetTester tester, {Listing? listing}) async {
  tester.view.physicalSize = const Size(800, 3200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final f = Fakes();
  popped = null;

  await tester.pumpWidget(
    MaterialApp(
      scaffoldMessengerKey: messengerKey,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async {
            popped = await Navigator.push(
              context,
              MaterialPageRoute(
                settings: RouteSettings(
                  name: '/home/listing-form',
                  arguments: listing,
                ),
                builder: (_) => ListingFormScreen(
                  currentUserId: () => 'user1',
                  pickImage: f.pickImage,
                  pickImages: f.pickImages,
                  fetchImages: (_) async => f.existingUrls,
                  uploadSlot: (file, slot) async {
                    f.uploads.add('${file.path}->$slot');
                    return null;
                  },
                  onCreate: ({required listing}) async {
                    f.created = listing;
                    return f.createError;
                  },
                  onUpdate: ({required listing}) async {
                    f.updated = listing;
                    return null;
                  },
                ),
              ),
            );
          },
          child: const Text('افتح'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('افتح'));
  await tester.pumpAndSettle();
  return f;
}

Future<void> tapSlot(WidgetTester tester, int slot) async {
  await tester.tap(find.byKey(Key('image-slot-$slot')));
  await tester.pumpAndSettle();
}

// which picked file (by its bytes) is shown in a box, or null if empty
Uint8List? shownBytes(WidgetTester tester, int slot) {
  final images = find.descendant(
    of: find.byKey(Key('image-slot-$slot')),
    matching: find.byType(Image),
  );
  if (images.evaluate().isEmpty) return null;
  final provider = tester.widget<Image>(images).image;
  final memory =
      (provider is ResizeImage ? provider.imageProvider : provider)
          as MemoryImage;
  return memory.bytes;
}

Future<void> fillForm(WidgetTester tester) async {
  Future<void> type(String label, String text) async {
    final field = find.descendant(
      of: find
          .ancestor(of: find.text(label), matching: find.byType(Column))
          .first,
      matching: find.byType(TextFormField),
    );
    await tester.enterText(field, text);
  }

  await type('الموقع *', 'حي النسيم');
  await type('حصة الإيجار الشهرية (ريال) *', '700');
  await type('عدد الغرف *', '3');
  await type('عدد الحمامات *', '2');
  await type('عدد السكان الحاليين *', '1');
  await type('وصف السكن *', 'قريبة من الجامعة');

  await tester.tap(find.text('اختر الفرع'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('مكة المكرمة - العابدية').last);
  await tester.pumpAndSettle();

  await tester.tap(find.text('غير مفروش'));
  await tester.pumpAndSettle();
}

void main() {
  group('إنشاء إعلان', () {
    testWidgets('تبدأ فاضية بعنوان إنشاء إعلان', (tester) async {
      await openForm(tester);

      expect(find.text('إنشاء إعلان'), findsOneWidget);
      expect(find.text('نشر الإعلان'), findsOneWidget);
      for (var i = 0; i < 6; i++) {
        expect(shownBytes(tester, i), isNull);
      }
    });

    testWidgets('اختيار صور من مربع صغير يعبي من الصورة الرئيسية بالترتيب', (
      tester,
    ) async {
      final f = await openForm(tester);
      final a = fakeImage('a', width: 1), b = fakeImage('b', width: 2);
      final c = fakeImage('c', width: 3);
      f.multiPicks.add([a, b, c]);

      await tapSlot(tester, 4);

      expect(f.limits, [6]);
      expect(shownBytes(tester, 0), await a.readAsBytes());
      expect(shownBytes(tester, 1), await b.readAsBytes());
      expect(shownBytes(tester, 2), await c.readAsBytes());
      expect(shownBytes(tester, 3), isNull);
    });

    testWidgets('المربع الفاضي بعدها يكمل من أول مربع فاضي', (tester) async {
      final f = await openForm(tester);
      f.multiPicks
        ..add([fakeImage('a', width: 1), fakeImage('b', width: 2)])
        ..add([fakeImage('c', width: 3)]);

      await tapSlot(tester, 1);
      await tapSlot(tester, 5);

      expect(f.limits, [6, 4]);
      expect(
        shownBytes(tester, 2),
        await fakeImage('c', width: 3).readAsBytes(),
      );
    });

    testWidgets('الضغط على مربع فيه صورة يبدلها هي بس', (tester) async {
      final f = await openForm(tester);
      final a = fakeImage('a', width: 1), b = fakeImage('b', width: 2);
      final replacement = fakeImage('new', width: 5);
      f.multiPicks.add([a, b]);
      f.singlePicks.add(replacement);

      await tapSlot(tester, 0);
      await tapSlot(tester, 1);

      expect(shownBytes(tester, 0), await a.readAsBytes());
      expect(shownBytes(tester, 1), await replacement.readAsBytes());
      expect(f.limits, [6]);
    });

    testWidgets('ما ينشر بدون صورة رئيسية', (tester) async {
      final f = await openForm(tester);
      await fillForm(tester);

      await tester.tap(find.text('نشر الإعلان'));
      await tester.pumpAndSettle();

      expect(f.created, isNull);
      expect(find.text('أضف صورة رئيسية واحدة على الأقل'), findsOneWidget);
    });

    testWidgets('ما ينشر إذا فيه حقول فاضية', (tester) async {
      final f = await openForm(tester);
      f.multiPicks.add([fakeImage('a')]);
      await tapSlot(tester, 0);

      await tester.tap(find.text('نشر الإعلان'));
      await tester.pumpAndSettle();

      expect(f.created, isNull);
      expect(find.text('هذا الحقل مطلوب'), findsWidgets);
    });

    testWidgets('ينشر الإعلان ويرفع الصور ويرجع', (tester) async {
      final f = await openForm(tester);
      f.multiPicks.add([fakeImage('a'), fakeImage('b')]);
      await tapSlot(tester, 0);
      await fillForm(tester);

      await tester.tap(find.text('نشر الإعلان'));
      await tester.pumpAndSettle();

      final l = f.created!;
      expect(l.id, 'user1');
      expect(l.gender, 'male');
      expect(l.branch, 'abidiyah');
      expect(l.location, 'حي النسيم');
      expect(l.rentShare, 700);
      expect(l.rooms, 3);
      expect(l.bathrooms, 2);
      expect(l.currentRoommates, 1);
      expect(l.furnished, isFalse);
      expect(l.description, 'قريبة من الجامعة');
      expect(f.uploads, ['a->0', 'b->1']);
      expect(popped, isTrue);
    });

    testWidgets('إذا فشل الحفظ ما يرفع الصور ويبقى في الصفحة', (tester) async {
      final f = await openForm(tester);
      f.createError = 'لديك إعلان بالفعل';
      f.multiPicks.add([fakeImage('a')]);
      await tapSlot(tester, 0);
      await fillForm(tester);

      await tester.tap(find.text('نشر الإعلان'));
      await tester.pumpAndSettle();

      expect(f.uploads, isEmpty);
      expect(find.text('لديك إعلان بالفعل'), findsOneWidget);
      expect(find.byType(ListingFormScreen), findsOneWidget);
    });

    testWidgets('تغيير الفئة يمسح الفرع إذا ما يناسبها', (tester) async {
      await openForm(tester);
      await tester.tap(find.text('اختر الفرع'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('مكة المكرمة - العابدية').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('إناث'));
      await tester.pumpAndSettle();

      expect(find.text('مكة المكرمة - العابدية'), findsNothing);
      expect(find.text('اختر الفرع'), findsOneWidget);
    });
  });

  group('تعديل الإعلان', () {
    testWidgets('يعبي البيانات والصور الموجودة', (tester) async {
      final f = await openForm(tester, listing: existing);
      await tester.pumpAndSettle();

      expect(find.text('تعديل الإعلان'), findsOneWidget);
      expect(find.text('حفظ التعديلات'), findsOneWidget);
      expect(find.text('مكة المكرمة، حي النسيم'), findsOneWidget);
      expect(find.text('500'), findsOneWidget);
      expect(find.text('شقة مفروشة'), findsOneWidget);
      expect(find.text('مكة المكرمة - العابدية'), findsOneWidget);
      expect(f.created, isNull);
    });

    testWidgets('يحط الصور الموجودة في مربعاتها', (tester) async {
      tester.view.physicalSize = const Size(800, 3200);
      tester.view.devicePixelRatio = 1;
      final f = Fakes()..existingUrls = ['u0', 'u1', null, null, null, null];
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  settings: RouteSettings(arguments: existing),
                  builder: (_) => ListingFormScreen(
                    currentUserId: () => 'user1',
                    fetchImages: (_) async => f.existingUrls,
                  ),
                ),
              ),
              child: const Text('افتح'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('افتح'));
      await tester.pumpAndSettle();

      String? url(int slot) {
        final images = find.descendant(
          of: find.byKey(Key('image-slot-$slot')),
          matching: find.byType(Image),
        );
        if (images.evaluate().isEmpty) return null;
        return (tester.widget<Image>(images).image as NetworkImage).url;
      }

      expect(url(0), 'u0');
      expect(url(1), 'u1');
      expect(url(2), isNull);
      tester.view.reset();
    });

    testWidgets('يحفظ التعديلات ويرفع بس الصور الجديدة', (tester) async {
      final f = await openForm(tester, listing: existing);
      f.existingUrls = List.filled(6, null);
      f.multiPicks.add([fakeImage('new')]);
      await tapSlot(tester, 0);

      final rent = find.widgetWithText(TextFormField, '500');
      await tester.enterText(rent, '650');
      await tester.tap(find.text('حفظ التعديلات'));
      await tester.pumpAndSettle();

      final l = f.updated!;
      expect(l.rentShare, 650);
      expect(l.furnished, isTrue);
      expect(l.createdAt, existing.createdAt);
      expect(f.created, isNull);
      expect(f.uploads, ['new->0']);
      expect(popped, isTrue);
    });
  });
}
