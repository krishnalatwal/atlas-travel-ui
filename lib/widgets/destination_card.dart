import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../theme.dart';
import 'atlas_image.dart';

/// A destination card for the Home 3D carousel.
///
/// The carousel passes [pageOffset] — how far this card is from the centre
/// of the viewport (-1 … 1) — and the card leans away in 3D (rotationY),
/// shrinks and dims as it leaves the centre. The photo inside also
/// parallaxes against the card, so the image feels deeper than the frame.
class DestinationCard extends StatelessWidget {
  final Destination destination;
  final double pageOffset;
  final bool isFavourite;
  final VoidCallback onTap;
  final VoidCallback onFavourite;

  const DestinationCard({
    super.key,
    required this.destination,
    required this.pageOffset,
    required this.isFavourite,
    required this.onTap,
    required this.onFavourite,
  });

  @override
  Widget build(BuildContext context) {
    final double clamped = pageOffset.clamp(-1.0, 1.0).toDouble();
    final double abs = clamped.abs();
    final double scale = 1 - abs * 0.10;
    final double opacity = 1 - abs * 0.35;

    final Matrix4 transform = Matrix4.identity()
      ..setEntry(3, 2, 0.0011)
      ..rotateY(clamped * 0.42)
      ..scale(scale);

    return Opacity(
      opacity: opacity.clamp(0.0, 1.0).toDouble(),
      child: Transform(
        transform: transform,
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AtlasColors.ink.withValues(alpha: 0.28),
                  blurRadius: 28,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  // Parallax photo: wider than the card, shifted by offset.
                  Align(
                    alignment: Alignment(-clamped * 0.6, 0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.95,
                      height: double.infinity,
                      child: Hero(
                        tag: 'destination-${destination.id}',
                        child: AtlasImage(url: destination.imageUrl),
                      ),
                    ),
                  ),
                  // Bottom gradient for legible text.
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          Colors.transparent,
                          Color(0x330A1E26),
                          Color(0xE60A1E26),
                        ],
                        stops: <double>[0.45, 0.72, 1.0],
                      ),
                    ),
                  ),
                  // Rating pill, top left.
                  Positioned(
                    top: 16,
                    left: 16,
                    child: AtlasPill(
                      label:
                          '${destination.ratingLabel} · ${destination.reviews} reviews',
                      icon: Icons.star_rounded,
                      foreground: AtlasColors.sandDeep,
                    ),
                  ),
                  // Favourite heart, top right.
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onFavourite,
                        customBorder: const CircleBorder(),
                        child: Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: AtlasColors.ink.withValues(alpha: 0.45),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isFavourite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 20,
                            color: isFavourite
                                ? const Color(0xFFFF6B5E)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Name, country, price — bottom.
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 18,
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
                        const SizedBox(height: 4),
                        Text(
                          destination.name,
                          style: const TextStyle(
                            fontFamily: 'Fraunces',
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          destination.tagline,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: <Widget>[
                            AtlasPill(
                              label:
                                  '${destination.priceLabel} / person',
                              background: AtlasColors.sand,
                              foreground: AtlasColors.ink,
                            ),
                            const SizedBox(width: 8),
                            AtlasPill(
                              label: destination.daysLabel,
                              icon: Icons.calendar_month_outlined,
                              background: Colors.white.withValues(alpha: 0.92),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.all(9),
                              decoration: const BoxDecoration(
                                color: AtlasColors.sand,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_outward_rounded,
                                size: 18,
                                color: AtlasColors.ink,
                              ),
                            ),
                          ],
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
    );
  }
}

/// Compact horizontal card for the "Popular now" row on Home.
class PopularDestinationTile extends StatelessWidget {
  final Destination destination;
  final VoidCallback onTap;

  const PopularDestinationTile({
    super.key,
    required this.destination,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 248,
        child: Container(
          decoration: BoxDecoration(
            color: AtlasColors.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AtlasColors.line),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: <Widget>[
              SizedBox(
                width: 92,
                height: double.infinity,
                child: AtlasImage(url: destination.imageUrl),
              ),
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        destination.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        destination.country,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: <Widget>[
                          const Icon(Icons.star_rounded,
                              size: 15, color: AtlasColors.sandDeep),
                          const SizedBox(width: 3),
                          Text(
                            destination.ratingLabel,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AtlasColors.ink,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'from ${destination.priceLabel}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AtlasColors.teal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
