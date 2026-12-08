import 'package:atlas_travel_ui/data/destinations.dart';
import 'package:atlas_travel_ui/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mock catalogue has six complete destinations', () {
    expect(atlasDestinations.length, 6);
    for (final Destination d in atlasDestinations) {
      expect(d.name.isNotEmpty, isTrue);
      expect(d.country.isNotEmpty, isTrue);
      expect(d.about.isNotEmpty, isTrue);
      expect(d.imageUrl, startsWith('https://images.unsplash.com/'));
      expect(d.rating, inInclusiveRange(4.0, 5.0));
      expect(d.price, greaterThan(0));
      expect(d.days, greaterThan(0));
      expect(d.itinerary.isNotEmpty, isTrue);
      expect(d.includes.isNotEmpty, isTrue);
    }
    expect(
      atlasDestinations.map((Destination d) => d.id).toSet().length,
      6,
    );
  });

  testWidgets('splash shows the Atlas wordmark, then moves to onboarding',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AtlasApp());
    expect(find.text('ATLAS'), findsOneWidget);
    expect(find.text('TRAVEL, BEAUTIFULLY PLANNED'), findsOneWidget);

    // Splash auto-navigates after ~2.6 s.
    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.textContaining('Hidden places'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
  });
}
