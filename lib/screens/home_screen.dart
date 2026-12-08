import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../data/destinations.dart';
import '../theme.dart';
import 'detail_screen.dart';
import '../widgets/destination_card.dart';

/// Atlas Home / Discover.
///
/// Header greeting, a working search field, category chips that filter,
/// and the hero 3D destination carousel — cards rotate in perspective
/// (rotationY) based on how far they sit from the centre of the viewport.
/// Below it: a "Popular now" row and a small Atlas promise strip.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _carouselController =
      PageController(viewportFraction: 0.78, initialPage: 0);
  final TextEditingController _searchController = TextEditingController();

  String _category = 'All';
  String _query = '';
  final Set<String> _favourites = <String>{};
  double _page = 0;

  @override
  void initState() {
    super.initState();
    _carouselController.addListener(() {
      final double next = _carouselController.page ??
          _carouselController.initialPage.toDouble();
      if (next != _page) setState(() => _page = next);
    });
  }

  @override
  void dispose() {
    _carouselController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Destination> get _visible {
    return atlasDestinations.where((Destination d) {
      final bool matchesCategory =
          _category == 'All' || d.category == _category;
      final bool matchesQuery = _query.isEmpty ||
          d.name.toLowerCase().contains(_query) ||
          d.country.toLowerCase().contains(_query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openDetail(Destination destination) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(destination: destination),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Destination> visible = _visible;
    final List<Destination> popular =
        atlasDestinations.where((Destination d) => d.rating >= 4.8).toList();

    return Scaffold(
      backgroundColor: AtlasColors.cream,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(
                            color: AtlasColors.ink,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'A',
                            style: TextStyle(
                              fontFamily: 'Fraunces',
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: AtlasColors.sand,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Good morning, traveller',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontSize: 13),
                            ),
                            Text(
                              'Where to next?',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontSize: 17),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Stack(
                          children: <Widget>[
                            IconButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'No new notifications — your trips are all on track.'),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.notifications_outlined,
                                color: AtlasColors.ink,
                              ),
                            ),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Container(
                                width: 9,
                                height: 9,
                                decoration: const BoxDecoration(
                                  color: AtlasColors.sandDeep,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ).animate().fadeIn(duration: 500.ms),
                    const SizedBox(height: 22),
                    Text(
                      'Find a place\nworth the flight.',
                      style: Theme.of(context).textTheme.displayMedium,
                    ).animate().fadeIn(delay: 100.ms, duration: 500.ms),
                    const SizedBox(height: 18),
                    // Search — actually filters the carousel live.
                    TextField(
                      controller: _searchController,
                      onChanged: (String value) => setState(
                          () => _query = value.trim().toLowerCase()),
                      decoration: InputDecoration(
                        hintText: 'Search Santorini, Kyoto, Bali…',
                        hintStyle:
                            const TextStyle(color: AtlasColors.muted),
                        prefixIcon: const Icon(Icons.search_rounded,
                            color: AtlasColors.teal),
                        suffixIcon: _query.isEmpty
                            ? null
                            : IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _query = '');
                                },
                                icon: const Icon(Icons.close_rounded,
                                    color: AtlasColors.muted),
                              ),
                        filled: true,
                        fillColor: AtlasColors.card,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(100),
                          borderSide:
                              const BorderSide(color: AtlasColors.line),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(100),
                          borderSide:
                              const BorderSide(color: AtlasColors.line),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(100),
                          borderSide: const BorderSide(
                              color: AtlasColors.teal, width: 1.5),
                        ),
                      ),
                    ).animate().fadeIn(delay: 180.ms, duration: 500.ms),
                    const SizedBox(height: 16),
                    // Category chips.
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: atlasCategories.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 8),
                        itemBuilder: (BuildContext context, int index) {
                          final String category = atlasCategories[index];
                          final bool selected = category == _category;
                          return ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            onSelected: (_) =>
                                setState(() => _category = category),
                            showCheckmark: false,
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
                        },
                      ),
                    ).animate().fadeIn(delay: 240.ms, duration: 500.ms),
                  ],
                ),
              ),
            ),
            // 3D carousel.
            SliverToBoxAdapter(
              child: SizedBox(
                height: 460,
                child: visible.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Icon(Icons.travel_explore_rounded,
                                size: 44, color: AtlasColors.muted),
                            const SizedBox(height: 12),
                            Text(
                              'No trips match "$_query".',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try another place, or clear the search.',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      )
                    : PageView.builder(
                        controller: _carouselController,
                        itemCount: visible.length,
                        itemBuilder:
                            (BuildContext context, int index) {
                          final Destination destination = visible[index];
                          final double offset =
                              (_page - index).clamp(-1.0, 1.0).toDouble();
                          return DestinationCard(
                            destination: destination,
                            pageOffset: offset.toDouble(),
                            isFavourite:
                                _favourites.contains(destination.id),
                            onTap: () => _openDetail(destination),
                            onFavourite: () => setState(() {
                              if (_favourites.contains(destination.id)) {
                                _favourites.remove(destination.id);
                              } else {
                                _favourites.add(destination.id);
                              }
                            }),
                          );
                        },
                      ),
              ),
            ),
            // Popular now.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 0, 8),
                child: Row(
                  children: <Widget>[
                    Text('Popular now',
                        style: Theme.of(context).textTheme.displaySmall),
                    const Spacer(),
                    Text(
                      '${popular.length} trips · 4.8★ and up',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(width: 24),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 108,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  scrollDirection: Axis.horizontal,
                  itemCount: popular.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (BuildContext context, int index) =>
                      PopularDestinationTile(
                    destination: popular[index],
                    onTap: () => _openDetail(popular[index]),
                  ),
                ),
              ),
            ),
            // Atlas promise strip.
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AtlasColors.heroGradient,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AtlasColors.sand,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.verified_outlined,
                            color: AtlasColors.ink, size: 26),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'The Atlas promise',
                              style: TextStyle(
                                fontFamily: 'Fraunces',
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Every trip is visited, vetted and planned by a real human — never scraped, never sponsored.',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.45,
                                color: Color(0xCCF7F1E5),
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
          ],
        ),
      ),
    );
  }
}
