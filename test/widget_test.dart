import 'package:atlas_travel_ui/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Atlas app launches to the splash screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AtlasApp());
    // Fire flutter_animate's zero-duration start timers; without a pump
    // they are still pending when the tree is disposed and the test
    // framework fails the test. The splash navigation timer itself is
    // cancelled in SplashScreen.dispose().
    await tester.pump(Duration.zero);
    expect(find.text('ATLAS'), findsOneWidget);
  });
}
