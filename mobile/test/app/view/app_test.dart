// Ignore for testing purposes
// ignore_for_file: prefer_const_constructors

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/app/app.dart';
import 'package:mobile/onboarding/onboarding.dart';
import 'package:mobile/profile/profile.dart';

void main() {
  group('App', () {
    testWidgets('navigates through the mobile shell', (tester) async {
      await tester.pumpWidget(App());
      await tester.pumpAndSettle();

      expect(find.byType(WelcomePage), findsOneWidget);
      expect(find.text('Great Flutter Template'), findsOneWidget);

      await tester.ensureVisible(find.text('Start sample flow'));
      await tester.tap(find.text('Start sample flow'));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingPage), findsOneWidget);
      expect(find.text('Sample flow'), findsOneWidget);

      await tester.ensureVisible(find.text('Continue to shell'));
      await tester.tap(find.text('Continue to shell'));
      await tester.pumpAndSettle();

      expect(find.text('Main feature surface'), findsOneWidget);
      expect(find.text('Run primary action'), findsOneWidget);

      await tester.tap(find.text('Matches'));
      await tester.pumpAndSettle();

      expect(
        find.text('Secondary workflows belong here.'),
        findsOneWidget,
      );

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfilePage), findsOneWidget);
      expect(find.text('Runtime QA'), findsOneWidget);
    });
  });
}
