import 'package:flutter_test/flutter_test.dart';
import 'package:scheduva/app/app.dart';

void main() {
  testWidgets('Splash screen renders and navigates to Welcome screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ScheduvaApp());

    expect(find.text('Scheduva'), findsOneWidget);
    expect(find.text('Plan your day with clarity'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Citizen Scheduling Made Simple'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
  });
}
