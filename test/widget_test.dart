import 'package:flutter_test/flutter_test.dart';

import 'package:finalproject_ischool/main.dart';

void main() {
  testWidgets('welcome screen opens trip planner', (tester) async {
    await tester.pumpWidget(const RehlatyApp());

    expect(find.text('Rehlaty'), findsOneWidget);
    expect(find.text('Start planning'), findsOneWidget);

    await tester.tap(find.text('Start planning'));
    await tester.pumpAndSettle();

    expect(find.text('Create your trip'), findsOneWidget);
    expect(find.text('Where to?'), findsOneWidget);
    expect(find.text('Cairo'), findsOneWidget);
  });
}
