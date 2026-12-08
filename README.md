# Atlas — 3D Travel Discovery UI

A polished, highly interactive **travel discovery UI demo** in Flutter — built
to test whether this kind of UI work is worth pursuing further.

**UI-only.** All six destinations are mock data with Unsplash photos. There is
no backend, no auth, no API key, no payment. The booking flow is a mock
bottom sheet — nothing is charged and nothing is actually booked.

## What is inside

| Screen | Highlights |
| --- | --- |
| **Splash** (~2.5 s) | Deep-teal gradient, rotating wireframe globe drawn with `CustomPainter` (arcs + rings + orbit dots), Atlas wordmark scaling in with a spring, auto-navigates to onboarding |
| **Onboarding** (3 pages) | `PageView` with parallax drift — (1) Discover: a destination card you can tilt in 3D with your finger, (2) Plan: itinerary cards stacking in one by one, (3) Travel: a slow-zoom parallax photo with a flight path. Skip / Next / Get Started + animated dots |
| **Home / Discover** | Greeting header, working search (filters the carousel live), category chips, and a hero **3D destination carousel** — cards lean away in perspective (`Matrix4` rotationY), shrink and dim off-centre, photos parallax inside the cards. Tap a card for the detail screen. Favourite hearts, "Popular now" row, Atlas promise strip |
| **Destination detail** | Hero image flight from Home, 3D tilt on the hero photo (drag it), stats row (rating / days / price), about copy, "What's included" chips, day-by-day itinerary timeline, and a **Book button** with a spring press → mock booking sheet (date chips, travellers stepper, live total, confirmation with a mock booking reference) |

**Destinations:** Santorini (Greece), Kyoto (Japan), Zermatt (Switzerland),
Bali (Indonesia), Chefchaouen (Morocco), Reykjavik (Iceland).

## Design

One cohesive system, used everywhere:

- **Palette:** deep teal ink `#0A1E26` / `#0D3232`, teal `#12726B`, aqua
  `#2AA198`, warm sand `#E3B96A` (the one warm accent), cream paper `#F7F1E5`
- **Type:** Fraunces (display serif) + Outfit (body sans), via `google_fonts`
- **Motion:** `flutter_animate` entrances, elastic spring-backs on every tilt,
  `Hero` flights between Home and Detail

## Tech

- Flutter 3.22+ / Dart 3.7+ (developed against Flutter 3.47.5)
- Dependencies, all free: `flutter_animate`, `google_fonts`,
  `cached_network_image` — no backend packages, no keys
- Tests: `test/atlas_test.dart` — catalogue integrity + splash → onboarding
  navigation

## Run it (on a Mac with Flutter installed)

```sh
cd atlas-travel-ui
flutter pub get
flutter analyze
flutter test
flutter run            # pick your phone / simulator, or:
flutter run -d macos   # desktop window
flutter run -d chrome  # web preview
```

First run needs internet: photos come from Unsplash and the fonts are
fetched from Google Fonts on first launch.

> **If a platform build complains about a missing generated file**
> (e.g. `GeneratedPluginRegistrant` or the Gradle wrapper), run this once
> from the project root — it regenerates the platform folders without
> touching `lib/` or `pubspec.yaml`:
>
> ```sh
> flutter create . --org com.krishnalatwal --project-name atlas_travel_ui
> flutter pub get
> ```

## Screen-record it for a reel (30–45 s)

1. `flutter run` on a real phone — the animations and tilt feel best there.
2. Record in this order, one continuous take if you can:
   - Splash globe spinning in (2.5 s — let it play out)
   - Swipe through the 3 onboarding pages; drag the Santorini card so it
     tilts; tap **Get Started**
   - On Home, slowly drag the carousel side to side so the cards lean in 3D,
     then tap a card
   - On Detail, drag the hero photo, scroll the itinerary, tap **Book this
     trip**, pick a date, tap **Confirm booking**
3. Keep the phone's status bar clean (Do Not Disturb on), record in portrait,
   and trim to the best 20–30 seconds.

## Project structure

```text
lib/
  main.dart                  AtlasApp entry point
  theme.dart                 AtlasColors + AtlasTheme + AtlasWordmark
  data/destinations.dart     Destination model + 6 mock destinations
  screens/
    splash_screen.dart       Globe painter + wordmark + auto-navigate
    onboarding_screen.dart   3-page PageView (Discover / Plan / Travel)
    home_screen.dart         Search, chips, 3D carousel, Popular now
    detail_screen.dart       Hero detail + itinerary + mock booking sheet
  widgets/
    tilt_card.dart           Pointer-driven 3D tilt + elastic spring-back
                             + AtlasGlobePainter (CustomPainter)
    destination_card.dart    3D carousel card + Popular tile
    atlas_image.dart         Cached image + pill chip
test/atlas_test.dart
android/ ios/ macos/ web/    Platform scaffolds (app name: Atlas,
                             android: com.krishnalatwal.atlas_travel_ui,
                             iOS/macOS: com.krishnalatwal.atlasTravelUi)
```

## Status

Written December 2026. **Not yet run or verified** — Flutter is not
installed on the machine where this was written, so please run
`flutter analyze` and `flutter test` on your Mac and report back any
errors before recording.
