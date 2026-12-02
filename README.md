# MindPal – Premium Flutter UI

A premium, responsive Flutter UI prototype for a short-form video wellness app.

## Included
- 45 screen destinations covering onboarding, authentication, dashboard, analytics, social, blocker, profile/settings and subscription.
- GetX navigation and lightweight UI state.
- Poppins typography, purple/lavender design system, reusable cards and controls.
- Dashboard charts using `fl_chart`.
- Sample preview data clearly marked as demo data.

## Run
1. Install Flutter stable.
2. Extract the project.
3. Run `flutter pub get`.
4. Run `flutter run`.

## Important implementation notes
This deliverable is the **UI and navigation phase**. Sample usage values are demo values, not real device tracking.
Actual per-Reel detection is not reliably exposed by Android/iOS public APIs. Android usage access generally provides app foreground time, not a dependable count of individual Reels/Shorts. Blocking and accessibility-based controls require careful permission UX and Play policy review. Firebase, billing, real tracking, and production authentication are intentionally not represented as already connected.

The app uses GetX. Screen catalogue and UI composition are in `lib/features/screens/screen_catalog.dart`.
