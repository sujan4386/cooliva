import 'package:flutter_test/flutter_test.dart';
import 'package:cooliva/app.dart';

void main() {
  testWidgets('COOLIVA splash transitions to Home screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CoolivaApp());

    // Splash screen is shown initially
    expect(find.text('COOLIVA'), findsOneWidget);
    expect(find.text('stay cool'), findsOneWidget);
    expect(find.text('stay safe'), findsOneWidget);

    // Wait for splash timer (2.4s) + transition
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Home screen is displayed
    expect(find.text('High Heat Advisory Today'), findsOneWidget);
    expect(find.text('Safety Tips'), findsOneWidget);
  });
}
