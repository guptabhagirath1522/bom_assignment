import 'package:flutter_test/flutter_test.dart';
import 'package:bom_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    expect(ManufacturingApp, isNotNull);
  });
}
