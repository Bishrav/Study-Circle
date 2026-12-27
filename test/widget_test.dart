import 'package:flutter_test/flutter_test.dart';
import 'package:studycircle/app.dart';
import 'package:studycircle/pages/onboarding_page.dart';
import 'package:studycircle/pages/splash_page.dart';

void main() {
  testWidgets('splash opens onboarding after the startup delay', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(SplashPage), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.byType(SplashPage), findsNothing);
    expect(find.byType(OnboardingPage), findsOneWidget);
  });
}
