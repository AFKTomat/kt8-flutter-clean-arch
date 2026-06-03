import 'package:flutter_test/flutter_test.dart';
import 'package:kt8_app/injection_container.dart' as di;
import 'package:kt8_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await di.initDependencies();
  });

  testWidgets('App shows tasks title', (WidgetTester tester) async {
    await tester.pumpWidget(const Kt8App());
    await tester.pump();

    expect(find.text('Задачи'), findsOneWidget);
  });
}
