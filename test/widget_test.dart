import 'package:flutter_test/flutter_test.dart';
import 'package:park_smart/main.dart';
import 'package:park_smart/screens/pages/explore_parking_screen.dart';

void main() {
  Future<void> openHome(WidgetTester tester) async {
    await tester.pumpWidget(const ParkSmartApp());
    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sign In'));
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
  }

  testWidgets('sign in opens the home screen', (tester) async {
    await openHome(tester);
    expect(find.text('Good Morning, Alex'), findsOneWidget);
  });

  testWidgets('profile navigation opens profile', (tester) async {
    await openHome(tester);
    await tester.ensureVisible(find.text('Profile').last);
    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Alex Thomas'), findsOneWidget);
  });

  testWidgets('explore navigation opens parking areas', (tester) async {
    await openHome(tester);
    await tester.ensureVisible(find.text('Explore').last);
    await tester.tap(find.text('Explore').last);
    await tester.pumpAndSettle();
    expect(find.text('Thrissur Round'), findsOneWidget);
  });

  testWidgets('parking action opens map', (tester) async {
    await openHome(tester);
    final parkingLabel = find.text('Where are you parking today?').last;
    await tester.ensureVisible(parkingLabel);
    await tester.pumpAndSettle();
    await tester.tap(parkingLabel, warnIfMissed: false);
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();
    expect(find.byType(ExploreParkingScreen), findsOneWidget);
  });
}
