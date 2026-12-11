import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_popup.dart';
import 'package:roommateapp/ui/widgets/contact_owner_popup.dart';
import 'package:roommateapp/ui/widgets/delete_listing_popup.dart';
import 'package:roommateapp/ui/widgets/fullwidth_button.dart';
import 'package:roommateapp/ui/widgets/logout_popup.dart';

// a screen with one button that opens the popup
Future<void> openPopup(WidgetTester tester, Widget popup) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showAppPopup(context, popup),
            child: const Text('افتح'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('افتح'));
  await tester.pumpAndSettle();
}

void main() {
  group('AppPopup', () {
    testWidgets('يعرض العنوان والمحتوى', (tester) async {
      await openPopup(
        tester,
        const AppPopup(heading: 'عنوان', child: Text('محتوى')),
      );

      expect(find.text('عنوان'), findsOneWidget);
      expect(find.text('محتوى'), findsOneWidget);
      expect(find.byIcon(Icons.close), findsOneWidget);
    });

    testWidgets('زر X يقفل النافذة', (tester) async {
      await openPopup(
        tester,
        const AppPopup(heading: 'عنوان', child: Text('محتوى')),
      );

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
      expect(find.byType(AppPopup), findsNothing);
    });

    testWidgets('زر X يكون يسار العنوان', (tester) async {
      await openPopup(
        tester,
        const AppPopup(heading: 'عنوان', child: Text('محتوى')),
      );

      final x = tester.getCenter(find.byIcon(Icons.close));
      final heading = tester.getCenter(find.text('عنوان'));
      expect(x.dx, lessThan(heading.dx));
    });
  });

  testWidgets('FullWidthButton.dangerAction لونه أحمر والكتابة بيضاء', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FullWidthButton.dangerAction(text: 'احذف', onTap: () {}),
        ),
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.style!.backgroundColor!.resolve({}), dangerColor);
    expect(button.style!.foregroundColor!.resolve({}), containerColor);
  });

  group('LogoutPopup', () {
    testWidgets('تسجيل الخروج يقفل النافذة وينفذ onConfirm', (tester) async {
      var confirmed = false;
      await openPopup(tester, LogoutPopup(onConfirm: () => confirmed = true));

      expect(find.text('تسجيل الخروج؟'), findsOneWidget);
      await tester.tap(find.text('تسجيل الخروج'));
      await tester.pumpAndSettle();

      expect(confirmed, isTrue);
      expect(find.byType(LogoutPopup), findsNothing);
    });

    testWidgets('إلغاء يقفل النافذة بدون ما ينفذ شي', (tester) async {
      var confirmed = false;
      await openPopup(tester, LogoutPopup(onConfirm: () => confirmed = true));

      await tester.tap(find.text('إلغاء'));
      await tester.pumpAndSettle();

      expect(confirmed, isFalse);
      expect(find.byType(LogoutPopup), findsNothing);
    });
  });

  group('DeleteListingPopup', () {
    testWidgets('نعم حذف الإعلان يقفل النافذة وينفذ onConfirm', (tester) async {
      var confirmed = false;
      await openPopup(
        tester,
        DeleteListingPopup(onConfirm: () => confirmed = true),
      );

      expect(find.text('حذف الإعلان؟'), findsOneWidget);
      expect(find.text('سيُحذف إعلانك ولن يظهر للطلاب.'), findsOneWidget);
      await tester.tap(find.text('نعم، حذف الإعلان'));
      await tester.pumpAndSettle();

      expect(confirmed, isTrue);
      expect(find.byType(DeleteListingPopup), findsNothing);
    });

    testWidgets('إلغاء يقفل النافذة بدون ما ينفذ شي', (tester) async {
      var confirmed = false;
      await openPopup(
        tester,
        DeleteListingPopup(onConfirm: () => confirmed = true),
      );

      await tester.tap(find.text('إلغاء'));
      await tester.pumpAndSettle();

      expect(confirmed, isFalse);
      expect(find.byType(DeleteListingPopup), findsNothing);
    });
  });

  testWidgets('ContactOwnerPopup يعرض الاسم والرقم وزر العودة يقفلها', (
    tester,
  ) async {
    await openPopup(
      tester,
      const ContactOwnerPopup(name: 'وائل كويدر', phone: '+966 50 000 0000'),
    );

    expect(find.text('تواصل مع صاحب الإعلان'), findsOneWidget);
    expect(find.text('وائل كويدر'), findsOneWidget);
    expect(find.textContaining('+966 50 000 0000'), findsOneWidget);

    await tester.tap(find.text('العودة إلى الإعلان'));
    await tester.pumpAndSettle();
    expect(find.byType(ContactOwnerPopup), findsNothing);
  });
}
