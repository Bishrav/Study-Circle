import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studycircle/pages/dashboard_page.dart';

void main() {
  testWidgets('dashboard shows upcoming sessions without a network connection',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Upcoming sessions'), findsOneWidget);
    expect(find.text('Flutter navigation'), findsOneWidget);
    expect(find.text('Today, 3:00 PM · Lab 2'), findsOneWidget);
    expect(find.text('REST API revision'), findsOneWidget);
  });

  testWidgets('students can scroll to the last group on a small screen',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 480));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    final lastGroup = find.text('Data Structures');
    await tester.scrollUntilVisible(
      lastGroup,
      120,
      scrollable: find.descendant(
        of: find.byType(DashboardHome),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pumpAndSettle();

    expect(lastGroup.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
