import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studycircle/pages/dashboard_page.dart';
import 'package:studycircle/widgets/study_widgets.dart';

void main() {
  testWidgets(
    'dashboard shows upcoming sessions without a network connection',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

      expect(find.text('Upcoming sessions'), findsOneWidget);
      expect(find.text('Flutter navigation'), findsOneWidget);
      expect(find.text('Today, 3:00 PM · Lab 2'), findsOneWidget);
      expect(find.text('REST API revision'), findsOneWidget);
    },
  );

  testWidgets('students can scroll to the last group on a small screen', (
    tester,
  ) async {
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

  testWidgets('four destinations switch content and selected icons', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    final bar = find.byType(BottomNavigationBar);
    final navigation = tester.widget<BottomNavigationBar>(bar);
    expect(navigation.currentIndex, 0);
    expect(navigation.backgroundColor, Colors.white);
    expect(navigation.selectedItemColor, studyBlue);
    expect(navigation.unselectedItemColor, studyMuted);
    expect(navigation.items.map((item) => item.label), [
      'Home',
      'Groups',
      'Sessions',
      'Profile',
    ]);

    for (final (label, index, icon, content) in [
      ('Groups', 1, Icons.groups, 'Flutter Study Circle'),
      ('Sessions', 2, Icons.event, 'REST API revision'),
      ('Profile', 3, Icons.person, 'Asha Rai'),
      ('Home', 0, Icons.home, 'Dashboard'),
    ]) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(tester.widget<BottomNavigationBar>(bar).currentIndex, index);
      expect(
        find.descendant(of: bar, matching: find.byIcon(icon)),
        findsOneWidget,
      );
      expect(find.text(content).hitTestable(), findsOneWidget);
      if (index != 0) {
        expect(
          find.descendant(of: bar, matching: find.byIcon(Icons.home_outlined)),
          findsOneWidget,
        );
        expect(find.text('Dashboard'), findsNothing);
      }
    }
  });

  testWidgets('Home keeps its scroll position across tabs on compact screens', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 480));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));
    await tester.drag(find.byType(DashboardHome), const Offset(0, -450));
    await tester.pumpAndSettle();
    final group = find.text('Data Structures');
    expect(group.hitTestable(), findsOneWidget);
    final position = tester.getTopLeft(group);
    for (final label in ['Groups', 'Sessions', 'Profile', 'Home']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
    expect(group.hitTestable(), findsOneWidget);
    expect(tester.getTopLeft(group), position);
  });
}
