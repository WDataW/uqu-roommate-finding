import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// roommateapp = اسم المشروع من السطر name: في pubspec.yaml
import 'package:roommateapp/ui/widgets/labeled_input.dart';

// يحط الـ widget داخل تطبيق صغير عشان نقدر نختبره
Future<void> show(WidgetTester tester, Widget child) => tester.pumpWidget(
      MaterialApp(home: Scaffold(body: child)),
    );

// يجيب الحقل الداخلي عشان نفحص خصائصه
TextField field(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField));

void main() {
  // ============================================================
  // المطلوب ١: widget فيه حقل إدخال وفوقه label
  // ============================================================
  group('المطلوب ١: حقل إدخال مع label', () {
    testWidgets('فيه عنوان وفيه حقل', (tester) async {
      await show(tester, const LabeledInput(label: 'الاسم', type: 'name'));

      expect(find.text('الاسم'), findsOneWidget); // العنوان موجود
      expect(find.byType(TextField), findsOneWidget); // الحقل موجود
    });
  });

  // ============================================================
  // المطلوب ٢: الـ label نص أرسله أنا ويتغير
  // ============================================================
  group('المطلوب ٢: الـ label يتغير حسب اللي أرسله', () {
    testWidgets('يعرض أي نص أرسله', (tester) async {
      await show(tester, const LabeledInput(label: 'أي عنوان', type: 'name'));
      expect(find.text('أي عنوان'), findsOneWidget);

      await show(tester, const LabeledInput(label: 'عنوان ثاني', type: 'name'));
      expect(find.text('عنوان ثاني'), findsOneWidget);
      expect(find.text('أي عنوان'), findsNothing);
    });
  });

  // ============================================================
  // المطلوب ٣: يستقبل واحد من الأنواع الأربعة
  // ============================================================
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

  // ============================================================
  // المطلوب ٤: widget واحد يعطي الحقل المناسب لكل نوع
  // ============================================================
  group('المطلوب ٤: كل نوع يطلع بالشكل المناسب', () {
    testWidgets('emailAddress: كيبورد إيميل', (tester) async {
      await show(tester, const LabeledInput(label: 'البريد', type: 'emailAddress'));
      expect(field(tester).keyboardType, TextInputType.emailAddress);
      expect(field(tester).obscureText, isFalse);
    });

    testWidgets('password: مخفي، وزر العين يظهره', (tester) async {
      await show(tester, const LabeledInput(label: 'كلمة المرور', type: 'password'));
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
        LabeledInput(label: 'الجوال', type: 'phoneNumber', controller: controller),
      );
      expect(field(tester).keyboardType, TextInputType.phone);

      await tester.enterText(find.byType(TextField), '05ab12');
      expect(controller.text, '0512');
    });
  });
}
