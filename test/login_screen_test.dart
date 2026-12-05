import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:roommateapp/ui/screens/login_screen.dart';
import 'package:roommateapp/ui/widgets/labeled_input.dart';

void main() {
  late List<List<String>> calls;
  late String? result;

  Future<String?> fakeLogIn(String email, String password) async {
    calls.add([email, password]);
    return result;
  }

  Future<void> show(WidgetTester tester) => tester.pumpWidget(
        MaterialApp(home: LoginScreen(onLogIn: fakeLogIn)),
      );

  Future<void> fill(WidgetTester tester, String email, String password) async {
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), email);
    await tester.enterText(fields.at(1), password);
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
  }

  setUp(() {
    calls = [];
    result = null;
  });

  testWidgets('يعرض العنوان والحقلين والزر', (tester) async {
    await show(tester);

    expect(find.text('تسجيل الدخول'), findsNWidgets(2));
    expect(find.text('البريد الإلكتروني'), findsOneWidget);
    expect(find.text('كلمة المرور'), findsOneWidget);
    expect(find.byType(LabeledInput), findsNWidgets(2));
    expect(find.byType(Form), findsOneWidget);
  });

  testWidgets('ما يرسل إذا الحقول فاضية', (tester) async {
    await show(tester);
    await submit(tester);

    expect(calls, isEmpty);
    expect(find.text('هذا الحقل مطلوب'), findsNWidgets(2));
  });

  testWidgets('ما يرسل إذا الإيميل غلط', (tester) async {
    await show(tester);
    await fill(tester, 'abc', '12345678');
    await submit(tester);

    expect(calls, isEmpty);
    expect(find.text('البريد الإلكتروني غير صالح'), findsOneWidget);
  });

  testWidgets('يرسل الإيميل وكلمة المرور ويعرض النجاح', (tester) async {
    await show(tester);
    await fill(tester, ' ali@test.com ', '12345678');
    await submit(tester);

    expect(calls, [
      ['ali@test.com', '12345678'],
    ]);
    expect(find.text('تم تسجيل الدخول بنجاح'), findsOneWidget);
  });

  testWidgets('يعرض رسالة الخطأ من logIn', (tester) async {
    result = 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
    await show(tester);
    await fill(tester, 'ali@test.com', '12345678');
    await submit(tester);

    expect(find.text(result!), findsOneWidget);
  });
}
