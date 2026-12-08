import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../data/destinations.dart';
import '../theme.dart';
import '../widgets/atlas_image.dart';
import '../widgets/tilt_card.dart';
import 'home_screen.dart';

/// Onboarding — three pages in a PageView, each with its own Flutter-built
/// illustration, parallax drift and a staggered entrance.
///
/// 1. Discover hidden places — a tilting destination card.
/// 2. Plan a trip in seconds — animated itinerary cards.
/// 3. Travel with Atlas — a parallax photo with a flight path.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
    );
  }

  void _next() {
    if (_page == 2) {
      _goHome();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Destination santorini = atlasDestinations.first;
    return Scaffold(
      backgroundColor: AtlasColors.cream,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: <Widget>[
                  const AtlasWordmark(
                    size: 22,
                    color: AtlasColors.ink,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _goHome,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AtlasColors.muted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (int value) => setState(() => _page = value),
                children: <Widget>[
                  _DiscoverPage(destination: santorini),
                  const _PlanPage(),
                  const _TravelPage(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
              child: Row(
                children: <Widget>[
                  Row(
                    children: List<Widget>.generate(3, (int i) {
                      final bool active = i == _page;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 6),
                        width: active ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: active
                              ? AtlasColors.ink
                              : AtlasColors.ink.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(100),
                        ),
                      );
                    }),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: _next,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(_page == 2 ? 'Get Started' : 'Next'),
                        const SizedBox(width: 6),
                        Icon(
                          _page == 2
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageHeadline extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String body;

  const _PageHeadline({
    required this.eyebrow,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            eyebrow.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.4,
              color: AtlasColors.sandDeep,
            ),
          ),
          const SizedBox(height: 10),
          Text(title, style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 10),
          Text(
            body,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: AtlasColors.muted),
          ),
        ],
      ),
    );
  }
}

/// Page 1 — a real destination card you can tilt with your finger.
class _DiscoverPage extends StatelessWidget {
  final Destination destination;

  const _DiscoverPage({required this.destination});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const _PageHeadline(
          eyebrow: '01 — Discover',
          title: 'Hidden places,\nfound for you.',
          body:
              'Atlas curates six extraordinary trips at a time — no endless scrolling, no tourist traps. Just places worth the flight.',
        ),
        const SizedBox(height: 28),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: TiltCard(
              maxTilt: 0.16,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: AtlasColors.ink.withValues(alpha: 0.30),
                      blurRadius: 32,
                      offset: const Offset(0, 18),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      AtlasImage(url: destination.imageUrl),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: <Color>[
                              Colors.transparent,
                              Color(0xCC0A1E26),
                            ],
                            stops: <double>[0.55, 1.0],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        bottom: 18,
                        right: 18,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              destination.country.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                                color: AtlasColors.sand,
                              ),
                            ),
                            Text(
                              destination.name,
                              style: const TextStyle(
                                fontFamily: 'Fraunces',
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'from ${destination.priceLabel} · ${destination.daysLabel}',
                              style: TextStyle(
                                fontSize: 13,
                                color:
                                    Colors.white.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            'Drag the card — it tilts in 3D',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const SizedBox(height: 8),
      ],
    ).animate().fadeIn(duration: 500.ms);
  }
}

/// Page 2 — itinerary cards that stack in one after another.
class _PlanPage extends StatelessWidget {
  const _PlanPage();

  static const List<(String, String, String)> _steps =
      <(String, String, String)>[
    ('Day 1', 'Arrive in Oia', 'Caldera walk at golden hour'),
    ('Day 2', 'Red Beach & Akrotiri', 'Morning swim, ancient city'),
    ('Day 3', 'Catamaran day', 'Sail the caldera at sunset'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const _PageHeadline(
          eyebrow: '02 — Plan',
          title: 'A whole trip,\nplanned in seconds.',
          body:
              'Every Atlas trip comes with a day-by-day plan, stays and transport included. Pick a date, pick your people, and you are done.',
        ),
        const SizedBox(height: 28),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: <Widget>[
                for (int i = 0; i < _steps.length; i++)
                  _ItineraryRow(
                    day: _steps[i].$1,
                    title: _steps[i].$2,
                    detail: _steps[i].$3,
                    isLast: i == _steps.length - 1,
                  )
                      .animate()
                      .fadeIn(delay: (200 + i * 160).ms, duration: 450.ms)
                      .slideX(begin: 0.25, end: 0, duration: 500.ms,
                          curve: Curves.easeOutCubic),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _ItineraryRow extends StatelessWidget {
  final String day;
  final String title;
  final String detail;
  final bool isLast;

  const _ItineraryRow({
    required this.day,
    required this.title,
    required this.detail,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: AtlasColors.teal,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded,
                    size: 18, color: Colors.white),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AtlasColors.teal.withValues(alpha: 0.25),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: AtlasColors.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AtlasColors.line),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    day.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                      color: AtlasColors.sandDeep,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(title,
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(detail,
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Page 3 — parallax travel photo with a dotted flight path.
class _TravelPage extends StatelessWidget {
  const _TravelPage();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const _PageHeadline(
          eyebrow: '03 — Travel',
          title: 'Go further,\nwith Atlas.',
          body:
              'Flights, stays, guides and local tips — handled in one place, so the only thing left to decide is where to go next.',
        ),
        const SizedBox(height: 28),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  const AtlasImage(url: atlasOnboardingTravelPhoto)
                      .animate()
                      .scale(
                        begin: const Offset(1.15, 1.15),
                        end: const Offset(1.0, 1.0),
                        duration: 2400.ms,
                        curve: Curves.easeOutCubic,
                      ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          Colors.transparent,
                          Color(0xB30A1E26),
                        ],
                        stops: <double>[0.55, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: const AtlasPill(
                      label: 'Next departure · Fri 12 Dec',
                      icon: Icons.flight_takeoff_rounded,
                    ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
                  ),
                  Positioned(
                    left: 20,
                    bottom: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Text(
                          'DELHI  →  SANTORINI',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.0,
                            color: AtlasColors.sand,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Your next story starts at 06:40.',
                          style: TextStyle(
                            fontFamily: 'Fraunces',
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ).animate().fadeIn(delay: 350.ms, duration: 500.ms),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
