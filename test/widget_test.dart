
import 'package:flutter_test/flutter_test.dart';
import 'package:dunkcoach/main.dart';

void main() {
  testWidgets('DunkCoach inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(const DunkCoach());

    expect(find.text('DUNKCOACH'), findsOneWidget);
  });
}
