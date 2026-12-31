import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('Todo shell shows today view and navigation', (tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('YOUR DAY, YOUR PACE'), findsOneWidget);
    expect(find.text('Nothing on your list yet'), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);

    await tester.tap(find.text('Tasks').last);
    await tester.pumpAndSettle();
    expect(find.text('Your list is a blank canvas'), findsOneWidget);

    await tester.tap(find.text('Done').last);
    await tester.pumpAndSettle();
    expect(find.text('Your wins will show up here'), findsOneWidget);
  });
}
