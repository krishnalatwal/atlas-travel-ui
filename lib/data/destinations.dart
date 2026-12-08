/// Mock travel data for Atlas. UI-only demo — no network calls, no API keys.
/// All photos are Unsplash URLs (verified live, December 2026).
class ItineraryDay {
  final String day;
  final String title;
  final String detail;

  const ItineraryDay({
    required this.day,
    required this.title,
    required this.detail,
  });
}

class Destination {
  final String id;
  final String name;
  final String country;
  final String category;
  final String tagline;
  final String about;
  final String imageUrl;
  final double rating;
  final int reviews;
  final int days;
  final int price; // USD per person, mock
  final List<ItineraryDay> itinerary;
  final List<String> includes;

  const Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.category,
    required this.tagline,
    required this.about,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.days,
    required this.price,
    required this.itinerary,
    required this.includes,
  });

  String get priceLabel => '\$$price';
  String get daysLabel => '$days days';
  String get ratingLabel => rating.toStringAsFixed(1);
}

const String _img = '?auto=format&fit=crop&w=900&q=80';

const List<String> atlasCategories = <String>[
  'All',
  'Islands',
  'Mountains',
  'Culture',
  'Desert',
  'Arctic',
];

const List<Destination> atlasDestinations = <Destination>[
  Destination(
    id: 'santorini',
    name: 'Santorini',
    country: 'Greece',
    category: 'Islands',
    tagline: 'Whitewashed villages above a blue caldera.',
    about:
        'Santorini is a crescent of white villages perched on a volcanic cliff, '
        'looking out over the bluest water in the Aegean. Days here are slow: '
        'a swim at Red Beach in the morning, a long lunch in Oia, and the '
        'sunset everyone gathers to watch — and somehow it still surprises you.',
    imageUrl:
        'https://images.unsplash.com/photo-1613395877344-13d4a8e0d49e$_img',
    rating: 4.9,
    reviews: 2841,
    days: 6,
    price: 1240,
    itinerary: <ItineraryDay>[
      ItineraryDay(
        day: 'Day 1',
        title: 'Arrive in Oia',
        detail: 'Check in, caldera walk at golden hour, dinner on a terrace.',
      ),
      ItineraryDay(
        day: 'Day 2',
        title: 'Red Beach & Akrotiri',
        detail: 'Morning swim, then the buried Minoan city in the afternoon.',
      ),
      ItineraryDay(
        day: 'Day 3',
        title: 'Catamaran day',
        detail: 'Sail the caldera, swim at White Beach, sunset from the water.',
      ),
      ItineraryDay(
        day: 'Day 4',
        title: 'Fira to Oia hike',
        detail: 'The classic cliff path — 10 km of views, best started early.',
      ),
      ItineraryDay(
        day: 'Day 5',
        title: 'Wine & villages',
        detail: 'Assyrtiko tasting at Santo Wines, evening in Pyrgos.',
      ),
      ItineraryDay(
        day: 'Day 6',
        title: 'Slow morning, fly home',
        detail: 'One last swim, one last coffee above the caldera.',
      ),
    ],
    includes: <String>['Stay', 'Flights', 'Catamaran', 'Local guide'],
  ),
  Destination(
    id: 'kyoto',
    name: 'Kyoto',
    country: 'Japan',
    category: 'Culture',
    tagline: 'Temples, tea houses and quiet bamboo lanes.',
    about:
        'Kyoto rewards the early riser. At 7am the temples are empty, the '
        'bamboo grove is silent, and the city feels like it belongs to you. '
        'By evening the lanterns come on in Gion and the whole city turns '
        'to paper and gold.',
    imageUrl:
        'https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e$_img',
    rating: 4.9,
    reviews: 3120,
    days: 7,
    price: 1480,
    itinerary: <ItineraryDay>[
      ItineraryDay(
        day: 'Day 1',
        title: 'Gion at dusk',
        detail: 'Lantern-lit lanes, a first kaiseki dinner, jet-lag walk.',
      ),
      ItineraryDay(
        day: 'Day 2',
        title: 'Temples of the east',
        detail: 'Kiyomizu-dera at sunrise, then the streets of Higashiyama.',
      ),
      ItineraryDay(
        day: 'Day 3',
        title: 'Arashiyama bamboo',
        detail: 'Bamboo grove before the crowds, river boat in the afternoon.',
      ),
      ItineraryDay(
        day: 'Day 4',
        title: 'Tea ceremony',
        detail: 'A morning with a tea master, then Nishiki Market grazing.',
      ),
      ItineraryDay(
        day: 'Day 5',
        title: 'Fushimi Inari',
        detail: 'Ten thousand vermilion gates — go past the first hill.',
      ),
      ItineraryDay(
        day: 'Day 6',
        title: 'Day trip to Nara',
        detail: 'Deer park, Todai-ji and the great bronze Buddha.',
      ),
      ItineraryDay(
        day: 'Day 7',
        title: 'Last ramen, fly home',
        detail: 'One more bowl, one more shrine, then the train to Kansai.',
      ),
    ],
    includes: <String>['Stay', 'JR Pass', 'Tea ceremony', 'Local guide'],
  ),
  Destination(
    id: 'zermatt',
    name: 'Zermatt',
    country: 'Switzerland',
    category: 'Mountains',
    tagline: 'Glacier trails beneath the Matterhorn.',
    about:
        'Zermatt has no cars — just cowbells, electric taxis and the '
        'Matterhorn filling the sky at the end of every street. Ride the '
        'Gornergrat railway up to the glaciers, hike between mountain huts, '
        'and come back down for fondue.',
    imageUrl:
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4$_img',
    rating: 4.8,
    reviews: 1934,
    days: 5,
    price: 1890,
    itinerary: <ItineraryDay>[
      ItineraryDay(
        day: 'Day 1',
        title: 'Arrive car-free',
        detail: 'Train in, village stroll, first sight of the Matterhorn.',
      ),
      ItineraryDay(
        day: 'Day 2',
        title: 'Gornergrat railway',
        detail: 'Cogwheel train to 3,089 m — 29 peaks in one panorama.',
      ),
      ItineraryDay(
        day: 'Day 3',
        title: 'Five Lakes hike',
        detail: 'Stellisee, Grindjisee and the perfect Matterhorn reflection.',
      ),
      ItineraryDay(
        day: 'Day 4',
        title: 'Glacier Paradise',
        detail: 'Cable car to 3,883 m, ice palace, views into Italy.',
      ),
      ItineraryDay(
        day: 'Day 5',
        title: 'Fondue farewell',
        detail: 'Slow breakfast, one last walk, train down the valley.',
      ),
    ],
    includes: <String>['Stay', 'Rail pass', 'Cable cars', 'Mountain guide'],
  ),
  Destination(
    id: 'bali',
    name: 'Bali',
    country: 'Indonesia',
    category: 'Islands',
    tagline: 'Jungle villas, rice terraces and slow mornings.',
    about:
        'Bali is best taken slowly. Wake to jungle sounds, swim in a villa '
        'pool, walk the Tegallalang terraces before the heat, and end the '
        'day with a beach club sunset in Uluwatu. The island does the '
        'relaxing for you.',
    imageUrl:
        'https://images.unsplash.com/photo-1537996194471-e657df975ab4$_img',
    rating: 4.8,
    reviews: 4210,
    days: 8,
    price: 980,
    itinerary: <ItineraryDay>[
      ItineraryDay(
        day: 'Day 1',
        title: 'Ubud jungle villa',
        detail: 'Check in, pool swim, first Balinese massage.',
      ),
      ItineraryDay(
        day: 'Day 2',
        title: 'Rice terraces',
        detail: 'Tegallalang at sunrise, coffee plantation, jungle swing.',
      ),
      ItineraryDay(
        day: 'Day 3',
        title: 'Temples & waterfalls',
        detail: 'Tirta Empul water blessing, Tegenungan Falls.',
      ),
      ItineraryDay(
        day: 'Day 4',
        title: 'Mount Batur sunrise',
        detail: '2am start, breakfast cooked on volcanic steam at the top.',
      ),
      ItineraryDay(
        day: 'Day 5',
        title: 'Uluwatu & the coast',
        detail: 'Cliff temple, kecak fire dance, seafood on the beach.',
      ),
      ItineraryDay(
        day: 'Day 6',
        title: 'Nusa Penida day trip',
        detail: 'Kelingking Beach viewpoint and Angel’s Billabong.',
      ),
      ItineraryDay(
        day: 'Day 7',
        title: 'Beach day',
        detail: 'Surf lesson in Canggu, sunset at a beach club.',
      ),
      ItineraryDay(
        day: 'Day 8',
        title: 'Slow checkout',
        detail: 'One last jungle breakfast before the airport.',
      ),
    ],
    includes: <String>['Stay', 'Driver', 'Sunrise trek', 'Temple passes'],
  ),
  Destination(
    id: 'chefchaouen',
    name: 'Chefchaouen',
    country: 'Morocco',
    category: 'Desert',
    tagline: 'Blue-washed streets above the Rif Mountains.',
    about:
        'Chefchaouen is painted in fifty shades of blue — every door, '
        'staircase and wall. Wander the medina with no plan at all, haggle '
        'gently for woven blankets, then climb to the Spanish Mosque at '
        'sunset and watch the whole blue town turn gold.',
    imageUrl:
        'https://images.unsplash.com/photo-1539020140153-e479b8c22e70$_img',
    rating: 4.7,
    reviews: 1204,
    days: 5,
    price: 860,
    itinerary: <ItineraryDay>[
      ItineraryDay(
        day: 'Day 1',
        title: 'Into the blue medina',
        detail: 'Check into a riad, get happily lost in the blue lanes.',
      ),
      ItineraryDay(
        day: 'Day 2',
        title: 'Markets & weaving',
        detail: 'Blanket cooperatives, spice stalls, mint tea on a rooftop.',
      ),
      ItineraryDay(
        day: 'Day 3',
        title: 'Akchour waterfalls',
        detail: 'Day hike to the natural pools — swim if you dare.',
      ),
      ItineraryDay(
        day: 'Day 4',
        title: 'Rif Mountain drive',
        detail: 'Hill villages, goat herds, lunch with a local family.',
      ),
      ItineraryDay(
        day: 'Day 5',
        title: 'Sunset mosque hill',
        detail: 'Climb to the Spanish Mosque, watch the town turn gold.',
      ),
    ],
    includes: <String>['Stay', 'Riad', 'Hike guide', 'Airport transfer'],
  ),
  Destination(
    id: 'reykjavik',
    name: 'Reykjavik',
    country: 'Iceland',
    category: 'Arctic',
    tagline: 'Waterfalls, black sand and northern lights.',
    about:
        'Iceland feels like another planet that happens to have great '
        'coffee. Chase waterfalls along the south coast, walk a black-sand '
        'beach, soak in a geothermal lagoon, and if the sky cooperates, '
        'watch the aurora ripple green over the whole sky.',
    imageUrl:
        'https://images.unsplash.com/photo-1531366936337-7c912a4589a7$_img',
    rating: 4.9,
    reviews: 2567,
    days: 6,
    price: 1720,
    itinerary: <ItineraryDay>[
      ItineraryDay(
        day: 'Day 1',
        title: 'Reykjavik evening',
        detail: 'Colourful houses, Hallgrimskirkja tower, first hot dog.',
      ),
      ItineraryDay(
        day: 'Day 2',
        title: 'Golden Circle',
        detail: 'Thingvellir rift, Geysir and the Gullfoss waterfall.',
      ),
      ItineraryDay(
        day: 'Day 3',
        title: 'South coast',
        detail: 'Seljalandsfoss, Skogafoss, black sand at Reynisfjara.',
      ),
      ItineraryDay(
        day: 'Day 4',
        title: 'Glacier lagoon',
        detail: 'Jokulsarlon icebergs, Diamond Beach, seal spotting.',
      ),
      ItineraryDay(
        day: 'Day 5',
        title: 'Lagoon soak',
        detail: 'A slow afternoon in milky-blue geothermal water.',
      ),
      ItineraryDay(
        day: 'Day 6',
        title: 'Aurora hunt',
        detail: 'One last night out of the city, eyes on the sky.',
      ),
    ],
    includes: <String>['Stay', '4x4 rental', 'Lagoon entry', 'Aurora guide'],
  ),
];

/// The wide parallax photo used on onboarding page 3.
const String atlasOnboardingTravelPhoto =
    'https://images.unsplash.com/photo-1488646953014-85cb44e25828'
    '?auto=format&fit=crop&w=900&q=80';
