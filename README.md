# BhuGyan — Maps that teach

**BhuGyan** (भू‑ज्ञान, "Earth Knowledge") is an **offline, interactive India map
explorer** for school and competitive Geography. It shows a pan/zoom map of
India, lets you switch *thematic layers* (soils, forest cover, rivers, crops,
minerals, industries, climate, population, …), and adapts the whole experience
to **who you are** — a young student, a Class 10 board candidate, a UPSC
aspirant, or a teacher.

Content is drawn from the **NCERT Geography** textbooks, **Classes 6 to 12**,
and turned into living maps, level-appropriate "points to remember", and a
gamified quiz arena.

> Everything runs **fully offline**. No API keys, no tile servers, no internet.
> The India boundary is a bundled, simplified GeoJSON rendered with a
> `CustomPainter`; taps are resolved with point-in-polygon hit-testing.

---

## What makes it personal

On first launch you pick **who you are**. That single choice resolves to a
*content level* that drives everything — how much detail is shown, how it's
worded, which classes you see, and how hard the quizzes are.

| Persona | Classes seen | Content level |
| --- | --- | --- |
| **Student** | Locked to your class (4–12) | Foundation (4–6) · Core (7–10) · Advanced (11–12) |
| **UPSC Aspirant** | All classes | Advanced |
| **Teacher** | All classes | Educator |

Students are locked to their own class; aspirants and teachers can roam every
class. You can change persona, class or name anytime from the **Profile** tab.

---

## Features

- **Dynamic, interactive map** — pinch-zoom & pan (`InteractiveViewer`), tap a
  state or marker to inspect it, switch layers from the chip strip, browse
  chapters from the drawer, reset zoom with the FAB. Choosing a different
  layer recolours the whole map (choropleth, single-colour highlight, or point
  markers).
- **Points to Remember** — every layer has level-tagged key takeaways; the app
  shows the slice that suits your level (plain bullets for young learners,
  exam-angle facts for aspirants).
- **Bookmarks & Notes** — bookmark any layer or a tapped state/marker, jot
  free-text notes, and find them all in the **Library** tab. Stored on-device.
- **Gamified Quiz Arena**
  - **Per-chapter quizzes** generated directly from each chapter's map data, so
    content and quizzes never drift apart.
  - **Mixed Mock Test** — random questions across all chapters of a class for
    exam prep.
  - **Game mechanics** — XP & levels, coins, 1–3 stars per chapter, live combo
    streaks with bonus points, a daily streak, and **8 unlockable badges**.
  - **Animated results** — star reveal, count-up XP/coins, level-up banner, new
    badges and a confetti burst on strong scores.
- **Four-tab shell** — **Explore** (map) · **Quiz** · **Library** · **Profile**.

All personalization, library and game progress is persisted locally with
`shared_preferences`.

---

## Running it

You need the Flutter SDK (https://docs.flutter.dev/get-started). If you cloned a
source-only copy without platform folders, generate them once:

```bash
cd ncert_geo_explorer
flutter create .          # regenerates android/ ios/ web/ etc. (keeps lib/, assets/, pubspec)
flutter pub get
flutter run               # pick a device (Android/iOS/desktop/Chrome)
```

### Windows note — "not enough space on disk" (errno 112)

Flutter compiles through your system temp on `C:`. If `C:` is full you'll see
`FileSystemException: writeFrom failed … not enough space`. Point Flutter's temp
at a drive with free space, e.g. in **PowerShell**:

```powershell
$env:TEMP="F:\flutter_temp"; $env:TMP="F:\flutter_temp"; flutter run -d chrome
```

Make it permanent with `setx TEMP "F:\flutter_temp"; setx TMP "F:\flutter_temp"`
(then open a new terminal).

---

## A note on the data

The map data is **simplified and approximate, for learning** — not official
statistics. Curriculum content is sourced from the NCERT Geography textbooks
(Classes 6–12) and condensed into India-mappable thematic layers; where a state
has many soils/crops/minerals, the dominant or textbook-notable ones are used.
Marker coordinates are rounded.

For the Class 10 transport chapter, the [Bengaluru metro ward activity](https://lmo0317.github.io/modumath-probability-lab/bengaluru-metro-wards/?via=bhugyan_class10_transport)
by ModuMath includes the ward map, worked percentages and downloadable data.
The exercise in the app works offline. The map uses November 2026 station
points from OpenStreetMap contributors and ward boundaries from OpenCity.

> The bundled India-states GeoJSON predates the 2014 Telangana split, so
> Telangana is shown as part of Andhra Pradesh (and there is no separate
> Ladakh). Swap in a newer boundary file at
> `assets/data/india_states.geojson` (property `name`) to fix this — no code
> change is needed as long as state names match those used in the data files.

The NCERT source PDFs live in `Books/` (git-ignored, not shipped in the app).

---

## Project layout

```
lib/
  main.dart                     app entry (loads saved state, then runs the app)
  app.dart                      MaterialApp; routes onboarding vs. the app shell
  theme/app_theme.dart          colours, categorical palette
  models/
    geo_feature.dart            geometry types (polygons, bounds)
    chapter.dart                Chapter / ThematicLayer / MapMarker / LegendItem / KeyPoint
    user_profile.dart           Persona, ContentLevel, UserProfile
    library_item.dart           Bookmark, Note
    quiz.dart                   QuizQuestion, QuizConfig, QuizAttempt
    game.dart                   XP/levels, ChapterProgress, Badge, QuizReward
  services/
    geojson_loader.dart         parses the bundled GeoJSON
    map_projection.dart         lon/lat -> screen + tap hit-testing
    profile_service.dart        persists the active profile
    library_service.dart        persists bookmarks & notes
    quiz_generator.dart         builds quiz questions from curriculum data
    quiz_service.dart           persists quiz attempt history
    game_service.dart           persists XP, coins, stars, badges, streak
  data/
    curriculum_repository.dart  registry of all grades (4–12)
    class6..class12/            one *_data.dart per class (chapters + layers)
  widgets/
    india_map.dart              interactive map (zoom/pan/tap)
    india_map_painter.dart      the CustomPainter that draws everything
    layer_selector.dart         chip strip to switch layers
    legend_panel.dart           floating legend
    detail_panel.dart           slide-up info for a tapped state/marker
    points_panel.dart           "Points to Remember" sheet
    level_badge.dart            content-level pill
    confetti.dart               results-screen confetti (no dependency)
  screens/
    onboarding_screen.dart      first-run persona/class picker
    shell_screen.dart           bottom-nav shell
    home_screen.dart            Explore tab (class grid / chapter list)
    map_screen.dart             the map + controls
    library_screen.dart         bookmarks & notes
    quiz_home_screen.dart       gamified Quiz Arena
    quiz_screen.dart            quiz play + animated rewards
    profile_screen.dart         profile, stats, edit/reset
assets/
  data/india_states.geojson     bundled boundary (simplified)
```

---

## Extending the content

Curriculum is **data, not code**. Each class is one file under
`lib/data/classN/classN_data.dart` exposing
`static final List<Chapter> chapters = [...]`, wired into
`lib/data/curriculum_repository.dart`. To add or refine content, edit those
layer lists — the UI, points, and quizzes all rebuild automatically.

Layer authoring cheatsheet:

- **choropleth** — `type: LayerType.choropleth`, fill `stateCategories`
  (`{'State': 'Category'}`) and a `legend` of `LegendItem(label, colour)`.
- **highlight** — `type: LayerType.highlight`, `highlightStates: {...}`,
  `highlightColor`, `highlightLabel`.
- **markers** — `type: LayerType.markers`, `markers: [MapMarker(name, lat, lon,
  note: '...')]`.
- Optional `stateFacts` (`{'State': 'short fact'}`) shows in the detail panel,
  and `keyPoints` (level-tagged `KeyPoint`s) feed "Points to Remember".

State names in any layer must match those in
`assets/data/india_states.geojson`.

---

## Tests

```bash
flutter test
```

Covers persona→level resolution, grade locking, points filtering, quiz
generation, and structural validation of every authored class (non-empty
layers, legend↔category consistency, markers within India's bounds).
