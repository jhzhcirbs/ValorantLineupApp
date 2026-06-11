import 'package:flutter_test/flutter_test.dart';
import 'package:valorant_lineup_app/main.dart';

void main() {
  testWidgets('App renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ValorantLineupApp());
    expect(find.text('VALORANT LINEUPS'), findsOneWidget);
  });
}
