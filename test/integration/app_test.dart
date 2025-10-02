import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:task_challenge/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('flujo básico de abrir app', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text("Mis Tareas"), findsOneWidget);
  });
}
