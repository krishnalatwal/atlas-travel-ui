import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A 3D tilt wrapper: the child leans toward the pointer (up to [maxTilt]
/// radians on each axis) and springs back with an elastic ease when the
/// pointer leaves. Uses [Listener] rather than [GestureDetector] so it
/// never fights a surrounding scroll view — tilting works while scrolling.
class TiltCard extends StatefulWidget {
  final Widget child;
  final double maxTilt;
  final BorderRadiusGeometry? borderRadius;

  const TiltCard({
    super.key,
    required this.child,
    this.maxTilt = 0.14,
    this.borderRadius,
  });

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard>
    with SingleTickerProviderStateMixin {
  double _tiltX = 0;
  double _tiltY = 0;
  double _startX = 0;
  double _startY = 0;
  late final AnimationController _spring = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  @override
  void dispose() {
    _spring.dispose();
    super.dispose();
  }

  void _onPointerMove(PointerMoveEvent event, Size size) {
    _spring.stop();
    final Offset local = event.localPosition;
    final double nx =
        (local.dx / size.width - 0.5).clamp(-1.0, 1.0).toDouble();
    final double ny =
        (local.dy / size.height - 0.5).clamp(-1.0, 1.0).toDouble();
    setState(() {
      _tiltY = nx * widget.maxTilt;
      _tiltX = -ny * widget.maxTilt;
    });
  }

  void _onPointerUpOrCancel() {
    _startX = _tiltX;
    _startY = _tiltY;
    _spring
      ..removeListener(_onSpringTick)
      ..addListener(_onSpringTick)
      ..forward(from: 0);
  }

  void _onSpringTick() {
    final double t = Curves.elasticOut.transform(_spring.value);
    setState(() {
      _tiltX = _startX * (1 - t);
      _tiltY = _startY * (1 - t);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Size size = Size(constraints.maxWidth, constraints.maxHeight);
        final Matrix4 transform = Matrix4.identity()
          ..setEntry(3, 2, 0.0012)
          ..rotateX(_tiltX)
          ..rotateY(_tiltY);
        return Listener(
          onPointerMove: (PointerMoveEvent e) => _onPointerMove(e, size),
          onPointerUp: (_) => _onPointerUpOrCancel(),
          onPointerCancel: (_) => _onPointerUpOrCancel(),
          child: Transform(
            transform: transform,
            alignment: Alignment.center,
            child: widget.child,
          ),
        );
      },
    );
  }
}

/// The Atlas globe for the splash screen: concentric rings, meridian arcs
/// and orbit dots, drawn with [CustomPainter]. Wrapped in a
/// [RotationTransition] by the splash screen so the rings slowly turn.
class AtlasGlobePainter extends CustomPainter {
  final Color ringColor;
  final Color accentColor;

  const AtlasGlobePainter({
    required this.ringColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = math.min(size.width, size.height) / 2;

    final Paint ring = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final Paint accent = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final Paint dot = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    // Outer ring + dashed orbit ring.
    canvas.drawCircle(center, radius, ring);
    final double orbit = radius * 1.18;
    const double dash = 7;
    const double gap = 9;
    for (double a = 0; a < math.pi * 2; a += (dash + gap) / orbit) {
      final double x = center.dx + orbit * math.cos(a);
      final double y = center.dy + orbit * math.sin(a);
      canvas.drawLine(
        Offset(x, y),
        Offset(
          center.dx + orbit * math.cos(a + dash / orbit),
          center.dy + orbit * math.sin(a + dash / orbit),
        ),
        ring,
      );
    }

    // Meridians: ellipses squashed horizontally, like a wireframe globe.
    for (final double squash in <double>[0.28, 0.58, 0.86]) {
      final Rect rect = Rect.fromCenter(
        center: center,
        width: radius * 2 * squash,
        height: radius * 2,
      );
      canvas.drawOval(rect, ring);
    }
    // Latitude arcs.
    for (final double dy in <double>[-0.55, 0.0, 0.55]) {
      final double y = center.dy + radius * dy;
      final double halfChord =
          radius * math.sqrt(math.max(0, 1 - dy * dy));
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(center.dx, y),
          width: halfChord * 2,
          height: radius * 0.5,
        ),
        0,
        math.pi,
        false,
        ring,
      );
    }

    // Sand accent arc on the globe + two orbit dots.
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.72),
      -math.pi * 0.75,
      math.pi * 0.55,
      false,
      accent,
    );
    canvas.drawCircle(
      Offset(center.dx + orbit * 0.72, center.dy - orbit * 0.69),
      4.5,
      dot,
    );
    canvas.drawCircle(
      Offset(center.dx - orbit * 0.95, center.dy + orbit * 0.31),
      3.5,
      dot,
    );
    // Centre dot.
    canvas.drawCircle(center, 3, dot);
  }

  @override
  bool shouldRepaint(covariant AtlasGlobePainter oldDelegate) =>
      oldDelegate.ringColor != ringColor ||
      oldDelegate.accentColor != accentColor;
}
