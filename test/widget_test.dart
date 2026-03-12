import 'package:flutter_test/flutter_test.dart';
import 'package:bolt_clone/app.dart';

void main() {
  testWidgets('App launches', (WidgetTester tester) async {
    await tester.pumpWidget(const BoltApp());
    expect(find.text('Bolt'), findsOneWidget);
  });
}
