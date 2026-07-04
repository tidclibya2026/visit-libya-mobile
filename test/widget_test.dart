import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visit_libya_mobile/main.dart';

void main() {
  testWidgets(
    'Visit Libya splash screen opens the home screen',
    (WidgetTester tester) async {
      // تشغيل التطبيق
      await tester.pumpWidget(const VisitLibyaApp());

      // التأكد من ظهور شاشة البداية
      expect(find.text('VISIT LIBYA'), findsOneWidget);
      expect(find.text('اكتشف ليبيا… بذكاء'), findsOneWidget);

      // تجاوز مدة Splash والانتقال إلى Home
      await tester.pump(const Duration(milliseconds: 1900));
      await tester.pumpAndSettle();

      // التأكد من تحميل الصفحة الرئيسية
      expect(find.text('أهلاً بك في ليبيا 🇱🇾'), findsOneWidget);
      expect(find.text('اكتشف وجهتك القادمة'), findsOneWidget);

      // التمرير حتى بطاقة المرشد الذكي
      await tester.scrollUntilVisible(
        find.text('مرشد ليبيا الذكي'),
        300,
        scrollable: find.byType(Scrollable).first,
      );

      await tester.pumpAndSettle();

      // التأكد من ظهور البطاقة بعد التمرير
      expect(find.text('مرشد ليبيا الذكي'), findsOneWidget);
    },
  );
}