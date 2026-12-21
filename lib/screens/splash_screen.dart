import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme.dart';
import '../widgets/tilt_card.dart';
import 'onboarding_screen.dart';

/// Atlas splash: deep-teal gradient, a slowly rotating wireframe globe
/// (CustomPainter arcs + rings), the wordmark scaling in with a spring,
/// then an automatic move to onboarding after about 2.5 seconds.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat();

  // Cancellable so dispose() can stop the pending navigation instead of
  // leaking a timer past the widget's lifetime (Future.delayed cannot be
  // cancelled, which also failed widget tests with a pending-timer error).
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _navTimer = Timer(const Duration(milliseconds: 2600), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder<void>(
          pageBuilder: (BuildContext context, Animation<double> a,
                  Animation<double> b) =>
              const OnboardingScreen(),
          transitionsBuilder: (BuildContext context, Animation<double> a,
              Animation<double> b, Widget child) {
            return FadeTransition(opacity: a, child: child);
          },
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AtlasColors.heroGradient),
        child: Stack(
          children: <Widget>[
            // Soft sand glow, top right.
            Positioned(
              top: -90,
              right: -90,
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AtlasColors.sand.withValues(alpha: 0.14),
                ),
              ),
            ),
            // Soft teal glow, bottom left.
            Positioned(
              bottom: -110,
              left: -110,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AtlasColors.aqua.withValues(alpha: 0.16),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  RotationTransition(
                    turns: _spin,
                    child: SizedBox(
                      width: 190,
                      height: 190,
                      child: CustomPaint(
                        painter: const AtlasGlobePainter(
                          ringColor: Color(0x66F7F1E5),
                          accentColor: AtlasColors.sand,
                        ),
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 700.ms)
                      .scale(
                        begin: const Offset(0.85, 0.85),
                        duration: 900.ms,
                        curve: Curves.easeOutBack,
                      ),
                  const SizedBox(height: 28),
                  const AtlasWordmark(size: 46)
                      .animate()
                      .fadeIn(delay: 350.ms, duration: 600.ms)
                      .slideY(begin: 0.25, end: 0, duration: 700.ms,
                          curve: Curves.easeOutCubic),
                  const SizedBox(height: 12),
                  Text(
                    'TRAVEL, BEAUTIFULLY PLANNED',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 3.2,
                      color: AtlasColors.cream.withValues(alpha: 0.65),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 650.ms, duration: 600.ms),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: 26,
                    height: 26,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AtlasColors.sand,
                      backgroundColor:
                          AtlasColors.cream.withValues(alpha: 0.15),
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 900.ms, duration: 500.ms),
                ],
              ),
            ),
            Positioned(
              bottom: 36,
              left: 0,
              right: 0,
              child: Text(
                'Six places. One beautiful trip.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: AtlasColors.cream.withValues(alpha: 0.55),
                ),
              ).animate().fadeIn(delay: 1000.ms, duration: 600.ms),
            ),
          ],
        ),
      ),
    );
  }
}
