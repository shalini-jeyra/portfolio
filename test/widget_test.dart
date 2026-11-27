// Smoke test — verifies the homepage renders without throwing and shows
// the hero headline. The previous version of this file was still the
// default Flutter counter-app test (never updated to match this project),
// so it wasn't actually testing anything.

import 'package:flutter_test/flutter_test.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:portfolio/app/app.dart';
import 'package:portfolio/data/personal_info.dart';

void main() {
  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  testWidgets('Homepage renders hero content', (WidgetTester tester) async {
    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text(PersonalData.info.name.toUpperCase()), findsOneWidget);
    expect(find.text('Resume ↗'), findsWidgets);
  });
}
