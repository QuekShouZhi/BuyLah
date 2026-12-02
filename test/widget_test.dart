import 'package:flutter_test/flutter_test.dart';

import 'package:buylah/main.dart';

void main() {
  testWidgets('BuyLah app shell loads the dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const BuyLahApp());
    await tester.pumpAndSettle();

    expect(find.text('BuyLah'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Prices'), findsOneWidget);
    expect(find.text('Ask AI'), findsOneWidget);
  });
}
