# Lingo Breeze Clone

A precise replication of the Lingo Breeze onboarding and home flow animation in Flutter.

## Features

- **Custom Bezier Navigation:** Replicates the "hill" curve on the onboarding screen using `CustomPainter`.
- **Complex Animations:** Sine-wave water animation and boat bobbing physics.
- **Clean Architecture:** Separated models, widgets, and screens.
- **Responsive:** Adapts to basic screen sizes.

## Setup Instructions

1.  **Add Assets:**
    Create a folder `assets/images/` and add the following PNG files (you can use placeholders or crop them from the video frames):
    - `frog_pirate.png` (Screen 1, Slide 1)
    - `monk_pirate.png` (Screen 1, Slide 2)
    - `standing_pirate.png` (Screen 1, Slide 3)
    - `frog_circle.png` (Screen 1, Slide 4)
    - `boat_frog.png` (Screen 2, Boat)

2.  **Dependencies:**
    Run `flutter pub get` to install Google Fonts.

3.  **Run:**
    `flutter run`

## Tech Stack
- Flutter 3.x
- Google Fonts
- CustomPainter (for all complex shapes)