# SpeedRead Trainer

## Purpose

Help students and professionals improve reading speed while retaining key
information through guided drills and short comprehension quizzes.

## Implemented

- Responsive training dashboard and offline passage library
- Timed guided and RSVP reading sessions with comprehension quizzes
- WPM, accuracy, and retention scoring with adaptive recommendations
- Schulte focus drills, speed checkpoints, daily goals, and streaks
- Progress heatmap, pace trends, and weakness insights
- Material 3 light/dark themes and local progress persistence

## Local web run

The Flutter web host and package configuration are in `Source-Code/`.
Run `flutter pub get`, then `flutter run -d web-server --web-port 8080`
from that directory and open `http://127.0.0.1:8080/`.

The GitHub Actions workflow builds the web app with the repository base path
and deploys it to GitHub Pages on pushes to `main`.

APK/AAB outputs are not committed; the Pages workflow publishes only the web
build.
