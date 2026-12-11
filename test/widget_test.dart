import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studycircle/app.dart';
import 'package:studycircle/pages/dashboard_page.dart';
import 'package:studycircle/widgets/study_widgets.dart';

final registerLink = find.text("Don't have an account? Register");
final loginLink = find.text('Already have an account? Log in');

Future<void> tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder field(int index) => find.byType(TextFormField).at(index);

Future<void> start(WidgetTester tester, Size size) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const MyApp());
  expect(find.text('StudyCircle'), findsOneWidget);
  await tester.pump(const Duration(milliseconds: 1499));
  expect(find.text('Find your study group'), findsNothing);
  await tester.pump(const Duration(milliseconds: 1));
  await tester.pumpAndSettle();
  expect(find.text('Find your study group'), findsOneWidget);
}

void main() {
  testWidgets('walks through onboarding, registration and login', (
    tester,
  ) async {
    await start(tester, const Size(390, 884));
    expect(tester.getTopLeft(find.byType(StudyBook)).dy, 275);
    expect(
      tester.getRect(find.byType(FilledButton)),
      const Rect.fromLTWH(24, 792, 342, 48),
    );

    await tap(tester, find.text('Next'));
    expect(find.text('Plan a study session'), findsOneWidget);
    await tap(tester, find.text('Next'));
    expect(find.text('Share study materials'), findsOneWidget);
    await tap(tester, find.text('Get started'));

    expect(find.text('Enter your email address'), findsNothing);
    await tap(tester, find.text('Login'));
    expect(find.text('Enter your email address'), findsOneWidget);
    await tap(tester, registerLink);
    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Passwords do not match'), findsNothing);

    await tester.enterText(field(0), 'Demo Student');
    await tester.enterText(field(1), 'invalid');
    await tester.enterText(field(2), 'demo-password');
    await tester.enterText(field(3), 'different-password');
    expect(find.text('Passwords do not match'), findsNothing);
    await tap(tester, find.text('Register'));
    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.enterText(field(1), 'student@university.edu');
    await tester.enterText(field(3), 'demo-password');
    await tap(tester, find.text('Register'));
    expect(find.text('Create Account'), findsNothing);

    await tester.enterText(field(0), 'student@university.edu');
    await tester.enterText(field(1), 'demo-password');
    expect(
      tester.widget<EditableText>(find.byType(EditableText).last).obscureText,
      isTrue,
    );
    await tap(tester, find.byTooltip('Show password'));
    expect(
      tester.widget<EditableText>(find.byType(EditableText).last).obscureText,
      isFalse,
    );
    await tap(tester, find.text('Login'));

    final dashboard = find.byType(DashboardPage);
    expect(dashboard, findsOneWidget);
    final scaffold = tester.widget<Scaffold>(
      find.descendant(of: dashboard, matching: find.byType(Scaffold)),
    );
    expect(scaffold.backgroundColor, studyBackground);
    expect(scaffold.body, isNull);
    expect(scaffold.appBar, isNull);
    expect(scaffold.bottomNavigationBar, isNull);
  });

  for (final page in [1, 2, 3]) {
    testWidgets('Skip opens Login from onboarding page $page', (tester) async {
      await start(tester, const Size(320, 568));
      for (var number = 1; number < page; number++) {
        await tap(tester, find.text('Next'));
      }
      await tap(tester, find.text('Skip'));
      expect(find.text('Login'), findsOneWidget);
    });
  }

  testWidgets('small forms scroll above the keyboard and return to Login', (
    tester,
  ) async {
    await start(tester, const Size(320, 568));
    await tap(tester, find.text('Skip'));
    tester.view.viewInsets = const FakeViewPadding(bottom: 270);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();

    await tester.ensureVisible(field(1));
    await tester.enterText(field(1), 'demo-password');
    await tap(tester, registerLink);
    expect(find.text('Create Account'), findsOneWidget);
    await tester.ensureVisible(field(3));
    await tester.enterText(field(3), 'demo-password');
    await tap(tester, loginLink);
    expect(find.text('Login'), findsOneWidget);

    await tap(tester, registerLink);
    await tap(tester, find.byType(BackButton));
    expect(find.text('Login'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
