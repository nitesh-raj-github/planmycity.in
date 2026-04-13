import 'package:flutter_test/flutter_test.dart';
import 'package:planmycity/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PlanMyCityApp());
    expect(find.byType(PlanMyCityApp), findsOneWidget);
  });
}
