import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../theme.dart';

/// One photo, cached, with a sand shimmer while loading and a teal
/// placeholder if the network fails. Used for every destination image.
class AtlasImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const AtlasImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      placeholder: (BuildContext context, String url) => Container(
        width: width,
        height: height,
        color: AtlasColors.sandLight,
        child: const Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AtlasColors.teal,
            ),
          ),
        ),
      ),
      errorWidget: (BuildContext context, String url, Object error) =>
          Container(
        width: width,
        height: height,
        color: AtlasColors.deep,
        child: const Icon(Icons.image_not_supported_outlined,
            color: AtlasColors.sand, size: 28),
      ),
    );
  }
}

/// Small pill used for ratings, categories and "included" chips.
class AtlasPill extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color background;
  final Color foreground;
  final double fontSize;

  const AtlasPill({
    super.key,
    required this.label,
    this.icon,
    this.background = AtlasColors.card,
    this.foreground = AtlasColors.ink,
    this.fontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AtlasColors.ink.withValues(alpha: 0.10),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 13, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
