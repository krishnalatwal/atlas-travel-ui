import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'theme.dart';

void main() {
  runApp(const AtlasApp());
}

/// Atlas — a 3D Travel Discovery UI demo.
///
/// Flow: Splash (2.5 s) → Onboarding (3 pages) → Home / Discover →
/// Destination Detail (Hero flight, 3D tilt, mock booking sheet).
/// UI-only: all destinations are mock data, no backend, no API keys.
class AtlasApp extends StatelessWidget {
  const AtlasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atlas — Travel, beautifully planned',
      debugShowCheckedModeBanner: false,
      theme: AtlasTheme.light,
      home: const SplashScreen(),
    );
  }
}
