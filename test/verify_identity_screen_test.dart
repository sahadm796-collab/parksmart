import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:park_smart/screens/auth/verify_identity_screen.dart';

void main() {
  testWidgets('back button pops the verification route', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const ParkSmartVerifyIdentityScreen(),
                  ),
                );
              },
              child: const Text('Open verification'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open verification'));
    await tester.pumpAndSettle();
    expect(find.text('Verify your identity'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Open verification'), findsOneWidget);
  });

  testWidgets('verification invokes callback without navigating', (
    tester,
  ) async {
    String? verifiedCode;

    await tester.pumpWidget(
      MaterialApp(
        home: ParkSmartVerifyIdentityScreen(
          onVerify: (code) => verifiedCode = code,
        ),
      ),
    );

    await tester.ensureVisible(find.text('Verify & Continue'));
    await tester.tap(find.text('Verify & Continue'));
    await tester.pump();

    expect(verifiedCode, '7429');
    expect(find.text('Verify your identity'), findsOneWidget);
  });
}
