import 'package:flutter_test/flutter_test.dart';
import 'package:scheduva/app/app.dart';

void main() {
  testWidgets('Scheduva home screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const ScheduvaApp());

    expect(find.text('Scheduva'), findsOneWidget);
    expect(find.text('Upcoming Schedule'), findsOneWidget);
    expect(find.text('Add Task'), findsOneWidget);
  });
}
