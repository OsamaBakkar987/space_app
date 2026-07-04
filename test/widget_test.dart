import 'package:flutter_test/flutter_test.dart';

import 'package:space_app/main.dart';

void main() {
  testWidgets('Space app intro screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Explore\nThe\nUniverse'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
  });
}
