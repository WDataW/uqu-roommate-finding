import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:roommateapp/ui/widgets/labeled_input.dart';

Future<void> show(WidgetTester tester, Widget child) =>
    tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));

TextField field(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField));

void main() {
  group('المطلوب ١: حقل إدخال مع label', () {
    testWidgets('فيه عنوان وفيه حقل', (tester) async {
      await show(tester, const LabeledInput(label: 'الاسم', type: 'name'));

      expect(find.text('الاسم'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
    });
  });

  group('المطلوب ٢: الـ label يتغير حسب اللي أرسله', () {
    testWidgets('يعرض أي نص أرسله', (tester) async {
      await show(tester, const LabeledInput(label: 'أي عنوان', type: 'name'));
      expect(find.text('أي عنوان'), findsOneWidget);

      await show(tester, const LabeledInput(label: 'عنوان ثاني', type: 'name'));
      expect(find.text('عنوان ثاني'), findsOneWidget);
      expect(find.text('أي عنوان'), findsNothing);
    });
  });

  group('المطلوب ٣: يقبل الأنواع الأربعة', () {
    for (final type in ['emailAddress', 'password', 'name', 'phoneNumber']) {
      testWidgets('يقبل "$type"', (tester) async {
        await show(tester, LabeledInput(label: 'عنوان', type: type));
        expect(find.byType(LabeledInput), findsOneWidget);
      });
    }

    test('يرفض نوع غلط', () {
      expect(
        () => LabeledInput(label: 'عنوان', type: 'pasword'),
        throwsAssertionError,
      );
    });
  });

  group('المطلوب ٤: كل نوع يطلع بالشكل المناسب', () {
    testWidgets('emailAddress: كيبورد إيميل', (tester) async {
      await show(
        tester,
        const LabeledInput(label: 'البريد', type: 'emailAddress'),
      );
      expect(field(tester).keyboardType, TextInputType.emailAddress);
      expect(field(tester).obscureText, isFalse);
    });

    testWidgets('password: مخفي، وزر العين يظهره', (tester) async {
      await show(
        tester,
        const LabeledInput(label: 'كلمة المرور', type: 'password'),
      );
      expect(field(tester).obscureText, isTrue);

      await tester.tap(find.byIcon(Icons.visibility_outlined));
      await tester.pump();
      expect(field(tester).obscureText, isFalse);
    });

    testWidgets('name: كيبورد اسم', (tester) async {
      await show(tester, const LabeledInput(label: 'الاسم', type: 'name'));
      expect(field(tester).keyboardType, TextInputType.name);
      expect(field(tester).obscureText, isFalse);
    });

    testWidgets('phoneNumber: كيبورد أرقام، ويشيل الحروف', (tester) async {
      final controller = TextEditingController();
      await show(
        tester,
        LabeledInput(
          label: 'الجوال',
          type: 'phoneNumber',
          controller: controller,
        ),
      );
      expect(field(tester).keyboardType, TextInputType.phone);

      await tester.enterText(find.byType(TextField), '05ab12');
      expect(controller.text, '0512');
    });
  });
}
