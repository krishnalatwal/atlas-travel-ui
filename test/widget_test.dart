import 'package:atlas_travel_ui/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Atlas app launches to the splash screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AtlasApp());
    expect(find.text('ATLAS'), findsOneWidget);
  });
}
