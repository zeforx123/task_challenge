import 'package:flutter_test/flutter_test.dart';
import 'package:task_challenge/src/app.dart';
import 'package:task_challenge/src/data/repositories/task_repository.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(repository: TaskRepository()));

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);
  });
}
