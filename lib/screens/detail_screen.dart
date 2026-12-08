import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../data/destinations.dart';
import '../theme.dart';
import '../widgets/atlas_image.dart';
import '../widgets/tilt_card.dart';

/// Destination detail.
///
/// Hero image flight from Home, 3D tilt on the hero photo (drag it),
/// stats row, about copy, itinerary timeline, "what's included" chips,
/// and a Book button with a spring press that opens a mock booking sheet:
/// date chips, a travellers stepper, a live total — and a confirmation
/// state. No payment, no backend; the booking reference is a mock.
class DetailScreen extends StatelessWidget {
  final Destination destination;

  const DetailScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AtlasColors.cream,
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 380,
            pinned: true,
            backgroundColor: AtlasColors.ink,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AtlasColors.ink.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_rounded,
                    color: Colors.white),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  TiltCard(
                    maxTilt: 0.07,
                    child: Hero(
                      tag: 'destination-${destination.id}',
                      child: AtlasImage(url: destination.imageUrl),
                    ),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          Color(0x550A1E26),
                          Colors.transparent,
                          Color(0x990A1E26),
                        ],
                        stops: <double>[0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    bottom: 20,
                    right: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          destination.country.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.4,
                            color: AtlasColors.sand,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          destination.name,
                          style: const TextStyle(
                            fontFamily: 'Fraunces',
                            fontSize: 38,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          destination.tagline,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withValues(alpha: 0.88),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Stats row.
                  Row(
                    children: <Widget>[
                      _Stat(
                        icon: Icons.star_rounded,
                        value: destination.ratingLabel,
                        label: '${destination.reviews} reviews',
                      ),
                      const SizedBox(width: 8),
                      _Stat(
                        icon: Icons.calendar_month_outlined,
                        value: destination.daysLabel,
                        label: 'Guided trip',
                      ),
                      const SizedBox(width: 8),
                      _Stat(
                        icon: Icons.payments_outlined,
                        value: destination.priceLabel,
                        label: 'Per person',
                      ),
                    ],
                  ).animate().fadeIn(duration: 500.ms),
                  const SizedBox(height: 24),
                  Text('About this trip',
                      style: Theme.of(context).textTheme.displaySmall),
                  const SizedBox(height: 8),
                  Text(
                    destination.about,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: AtlasColors.muted),
                  ),
                  const SizedBox(height: 24),
                  Text('What’s included',
                      style: Theme.of(context).textTheme.displaySmall),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: destination.includes
                        .map(
                          (String item) => AtlasPill(
                            label: item,
                            icon: Icons.check_rounded,
                            foreground: AtlasColors.teal,
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 28),
                  Text('Your days, planned',
                      style: Theme.of(context).textTheme.displaySmall),
                  const SizedBox(height: 16),
                  ...destination.itinerary.asMap().entries.map(
                    (MapEntry<int, ItineraryDay> entry) {
                      final ItineraryDay day = entry.value;
                      final bool isLast =
                          entry.key == destination.itinerary.length - 1;
                      return _TimelineRow(
                        day: day,
                        isLast: isLast,
                      );
                    },
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
        decoration: BoxDecoration(
          color: AtlasColors.card,
          border: Border(top: BorderSide(color: AtlasColors.line)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: AtlasColors.ink.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: <Widget>[
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    destination.priceLabel,
                    style: const TextStyle(
                      fontFamily: 'Fraunces',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: AtlasColors.ink,
                    ),
                  ),
                  Text(
                    'per person · ${destination.daysLabel}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const Spacer(),
              _BookButton(destination: destination),
            ],
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _Stat({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AtlasColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AtlasColors.line),
        ),
        child: Column(
          children: <Widget>[
            Icon(icon, size: 20, color: AtlasColors.teal),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AtlasColors.ink,
              ),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final ItineraryDay day;
  final bool isLast;

  const _TimelineRow({required this.day, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: AtlasColors.sand,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  day.day.replaceAll('Day ', ''),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AtlasColors.ink,
                  ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AtlasColors.sand.withValues(alpha: 0.5),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(day.day.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                        color: AtlasColors.sandDeep,
                      )),
                  const SizedBox(height: 2),
                  Text(day.title,
                      style: Theme.of(context).textTheme.titleMedium),
                  Text(day.detail,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: AtlasColors.muted)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Book button with a spring press, opening the mock booking sheet.
class _BookButton extends StatefulWidget {
  final Destination destination;

  const _BookButton({required this.destination});

  @override
  State<_BookButton> createState() => _BookButtonState();
}

class _BookButtonState extends State<_BookButton> {
  double _scale = 1;

  void _openSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) =>
          _BookingSheet(destination: widget.destination),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.93),
      onTapUp: (_) {
        setState(() => _scale = 1);
        _openSheet();
      },
      onTapCancel: () => setState(() => _scale = 1),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutBack,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
          decoration: BoxDecoration(
            gradient: AtlasColors.sandGradient,
            borderRadius: BorderRadius.circular(100),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: AtlasColors.sandDeep.withValues(alpha: 0.45),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Text(
            'Book this trip',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AtlasColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// Mock booking sheet: pick a date, pick travellers, see the live total,
/// confirm — and get a mock booking reference. No payment is taken.
class _BookingSheet extends StatefulWidget {
  final Destination destination;

  const _BookingSheet({required this.destination});

  @override
  State<_BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<_BookingSheet> {
  static const List<String> _dates = <String>[
    'Fri 12 Dec',
    'Fri 09 Jan',
    'Fri 06 Feb',
  ];

  int _dateIndex = 0;
  int _travellers = 2;
  bool _confirmed = false;

  int get _total => widget.destination.price * _travellers;

  String get _reference =>
      'ATLAS-${widget.destination.id.toUpperCase()}-2026';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
      decoration: const BoxDecoration(
        color: AtlasColors.cream,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: AtlasColors.ink.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (!_confirmed) ...<Widget>[
              Text(
                'Book ${widget.destination.name}',
                style: Theme.of(context).textTheme.displaySmall,
              ),
              const SizedBox(height: 4),
              Text(
                '${widget.destination.country} · ${widget.destination.daysLabel} · ${widget.destination.priceLabel} per person',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AtlasColors.muted),
              ),
              const SizedBox(height: 20),
              Text('Departure',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: List<Widget>.generate(_dates.length, (int i) {
                  final bool selected = i == _dateIndex;
                  return ChoiceChip(
                    label: Text(_dates[i]),
                    selected: selected,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _dateIndex = i),
                    selectedColor: AtlasColors.ink,
                    backgroundColor: AtlasColors.card,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: selected
                          ? AtlasColors.cream
                          : AtlasColors.ink,
                    ),
                    side: const BorderSide(color: AtlasColors.line),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  Text('Travellers',
                      style: Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  _StepperButton(
                    icon: Icons.remove_rounded,
                    onTap: _travellers > 1
                        ? () => setState(() => _travellers--)
                        : null,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      '$_travellers',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  _StepperButton(
                    icon: Icons.add_rounded,
                    onTap: _travellers < 6
                        ? () => setState(() => _travellers++)
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AtlasColors.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AtlasColors.line),
                ),
                child: Row(
                  children: <Widget>[
                    Text(
                      '${widget.destination.priceLabel} × $_travellers travellers',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const Spacer(),
                    Text(
                      '\$$_total',
                      style: const TextStyle(
                        fontFamily: 'Fraunces',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Demo booking — no payment is taken and nothing is charged.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => setState(() => _confirmed = true),
                  child: Text('Confirm booking · \$$_total'),
                ),
              ),
            ] else ...<Widget>[
              Center(
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: const BoxDecoration(
                    color: AtlasColors.teal,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_rounded,
                      size: 44, color: Colors.white),
                ).animate().scale(
                      duration: 500.ms,
                      curve: Curves.elasticOut,
                    ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  'You’re going to ${widget.destination.name}!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'Departing ${_dates[_dateIndex]} · $_travellers travellers · \$$_total total',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AtlasColors.muted),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: AtlasPill(
                  label: 'Booking ref: $_reference',
                  background: AtlasColors.sandLight,
                  foreground: AtlasColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'This is a demo — no trip was actually booked.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Done'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _StepperButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool enabled = onTap != null;
    return Material(
      color: enabled ? AtlasColors.ink : AtlasColors.line,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(
            icon,
            size: 18,
            color: enabled ? AtlasColors.cream : AtlasColors.muted,
          ),
        ),
      ),
    );
  }
}
