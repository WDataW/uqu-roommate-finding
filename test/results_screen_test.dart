import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roommateapp/models/listing.dart';
import 'package:roommateapp/ui/screens/results_screen.dart';
import 'package:roommateapp/ui/widgets/listing_card.dart';
import 'package:roommateapp/ui/widgets/pill.dart';

Listing makeListing({
  String id = '1',
  int rent = 500,
  bool furnished = true,
  String location = 'النسيم',
}) {
  return Listing(
    id: id,
    gender: 'male',
    branch: 'abidiyah',
    location: location,
    description: '',
    rentShare: rent,
    rooms: 2,
    bathrooms: 1,
    currentRoommates: 2,
    furnished: furnished,
    createdAt: DateTime(2026, 8, 12),
  );
}

Future<void> openResults(
  WidgetTester tester,
  ListingsFetcher onFetch, {
  String route = '/listings/results?gender=male&branch=abidiyah',
}) async {
  tester.view.physicalSize = const Size(600, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      onGenerateRoute: (_) => MaterialPageRoute(
        settings: RouteSettings(name: route),
        builder: (_) =>
            ResultsScreen(onFetch: onFetch, fetchImage: (_) async => null),
      ),
    ),
  );
}

void main() {
  testWidgets('يرسل الفئة والفرع اللي في الرابط', (tester) async {
    final calls = <String>[];
    await openResults(tester, ({
      required String gender,
      required String branch,
    }) async {
      calls.add('$gender,$branch');
      return [];
    });
    await tester.pumpAndSettle();

    expect(calls, ['male,abidiyah']);
    expect(find.text('نتائج البحث'), findsOneWidget);
    expect(find.text('مكة المكرمة - العابدية - ذكور'), findsOneWidget);
  });

  testWidgets('يعرض كرت لكل إعلان ببياناته', (tester) async {
    await openResults(tester, ({
      required String gender,
      required String branch,
    }) async {
      return [
        makeListing(id: '1', rent: 500),
        makeListing(id: '2', rent: 700, furnished: false),
      ];
    });
    await tester.pumpAndSettle();

    expect(find.byType(ListingCard), findsNWidgets(2));
    expect(find.text('500'), findsOneWidget);
    expect(find.text('700'), findsOneWidget);
    expect(find.text('2 غرف'), findsNWidgets(2));
    expect(find.text('1 حمام'), findsNWidgets(2));
    expect(find.text('النسيم'), findsNWidgets(2));
    expect(find.text('فرع العابدية'), findsNWidgets(2));
    expect(find.text('12/8/2026'), findsNWidgets(2));
    expect(find.byType(Pill), findsOneWidget);
  });

  testWidgets('يعرض تحميل لين توصل النتائج', (tester) async {
    final completer = Completer<List<Listing>>();
    await openResults(
      tester,
      ({required String gender, required String branch}) => completer.future,
    );
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    completer.complete([]);
    await tester.pumpAndSettle();
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('يعرض رسالة إذا ما فيه إعلانات', (tester) async {
    await openResults(
      tester,
      ({required String gender, required String branch}) async => [],
    );
    await tester.pumpAndSettle();

    expect(find.text('لا توجد إعلانات حالياً'), findsOneWidget);
  });

  testWidgets('يعرض رسالة خطأ إذا فشل التحميل', (tester) async {
    await openResults(
      tester,
      ({required String gender, required String branch}) async =>
          throw Exception('x'),
    );
    await tester.pumpAndSettle();

    expect(find.text('تعذر تحميل الإعلانات، حاول مرة أخرى'), findsOneWidget);
  });

  testWidgets('ما يبحث إذا الرابط ناقص', (tester) async {
    var called = false;
    await openResults(tester, ({
      required String gender,
      required String branch,
    }) async {
      called = true;
      return [];
    }, route: '/listings/results');
    await tester.pumpAndSettle();

    expect(called, isFalse);
    expect(find.text('لم يتم تحديد الفئة أو الفرع'), findsOneWidget);
  });
}
