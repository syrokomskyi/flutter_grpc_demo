import 'package:app/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share/share.dart';

void main() {
  testWidgets('shows the initial call to action', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Get your Todo!'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('shows a fetched todo', (tester) async {
    await tester.pumpWidget(App(
      fetchTodo: (request) async => Todo(
        id: request.id,
        title: 'From test',
        completed: true,
      ),
    ));

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.textContaining('From test'), findsOneWidget);
    expect(find.text('Get your Todo!'), findsNothing);
  });

  testWidgets('shows a deliberate error state when the rpc fails',
      (tester) async {
    await tester.pumpWidget(App(
      fetchTodo: (request) async => throw StateError('offline'),
    ));

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('Todo service is unavailable.'), findsOneWidget);
  });
}
