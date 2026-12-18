import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:roommateapp/ui/styles.dart';
import 'package:roommateapp/ui/widgets/app_container.dart';
import 'package:roommateapp/ui/widgets/icon_stat.dart';
import 'package:roommateapp/ui/widgets/icon_text.dart';
import 'package:roommateapp/ui/widgets/pill.dart';
import 'package:roommateapp/ui/widgets/secondary_heading.dart';

Future<void> show(WidgetTester tester, Widget child) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  group('AppContainer', () {
    testWidgets('يعرض المحتوى داخل حاوية بيضاء بحواف', (tester) async {
      await show(tester, const AppContainer(child: Text('محتوى')));

      expect(find.text('محتوى'), findsOneWidget);
      final box = tester.widget<Container>(find.byType(Container));
      final decoration = box.decoration! as BoxDecoration;
      expect(decoration.color, containerColor);
      expect(decoration.borderRadius, BorderRadius.circular(mediumRadius));
    });

    testWidgets('ياخذ ارتفاع محتواه بس', (tester) async {
      await show(tester, const AppContainer(child: SizedBox(height: 50)));

      final height = tester.getSize(find.byType(AppContainer)).height;
      expect(height, 50 + mediumPadding * 2);
    });
  });

  group('Pill', () {
    testWidgets('النص الافتراضي مفروش', (tester) async {
      await show(tester, const Pill());
      expect(find.text('مفروش'), findsOneWidget);
    });

    testWidgets('ياخذ حجم النص اللي داخله بس', (tester) async {
      await show(
        tester,
        const Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [Pill()],
        ),
      );

      final pill = tester.getSize(find.byType(Container));
      final screen = tester.getSize(find.byType(Scaffold));
      expect(pill.width, lessThan(screen.width));
    });
  });

  testWidgets('IconText يعرض الأيقونة والنص', (tester) async {
    await show(
      tester,
      const IconText(icon: Icons.bathtub_outlined, text: '1 حمام'),
    );

    expect(find.byIcon(Icons.bathtub_outlined), findsOneWidget);
    expect(find.text('1 حمام'), findsOneWidget);
  });

  testWidgets('IconStat يعرض الأيقونة والرقم والنص فوق بعض', (tester) async {
    await show(
      tester,
      const IconStat(
        icon: Icons.group_outlined,
        value: '2',
        label: 'سكان حاليون',
      ),
    );

    final icon = tester.getCenter(find.byIcon(Icons.group_outlined));
    final value = tester.getCenter(find.text('2'));
    final label = tester.getCenter(find.text('سكان حاليون'));
    expect(icon.dy, lessThan(value.dy));
    expect(value.dy, lessThan(label.dy));
  });

  testWidgets('SecondaryHeading يعرض النص بحجم العنوان الثانوي', (
    tester,
  ) async {
    await show(tester, const SecondaryHeading(text: 'شقة مشتركة في حي النسيم'));

    final text = tester.widget<Text>(find.text('شقة مشتركة في حي النسيم'));
    expect(text.style!.fontSize, secondaryHeadingFontSize);
  });
}
