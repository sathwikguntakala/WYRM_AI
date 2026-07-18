import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:wyrm_ai/app/app.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: WyrmAIApp(),
      ),
    );

    expect(find.byType(WyrmAIApp), findsOneWidget);
  });
}