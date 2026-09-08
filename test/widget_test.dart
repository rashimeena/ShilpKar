import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/app/app.dart';

void main() {
  testWidgets('App initializes cleanly test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    expect(find.byType(ShilpkarApp), findsOneWidget);
  });
}
