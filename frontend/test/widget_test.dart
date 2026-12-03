import 'package:flutter_test/flutter_test.dart';
import 'package:calculatrice_soa_flutter/main.dart';

void main() {
  testWidgets('Calculator app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    expect(find.text('Calculatrice SOA'), findsOneWidget);
  });
}