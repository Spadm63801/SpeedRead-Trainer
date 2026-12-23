# SpeedRead Trainer

Offline-first reading practice app built with Flutter Material 3. No account or
network connection is required at runtime.

## Features

- Adaptive guided and RSVP reading sessions with comprehension quizzes
- WPM, comprehension accuracy, and retention scoring
- Offline Easy, Medium, and Hard passage library
- Schulte peripheral-vision drills and timed speed checkpoints
- Daily goals, streaks, progress heatmap, pace trends, and skill insights
- Light/dark/system themes and responsive layouts
- Local progress and settings stored with `shared_preferences`

## Run locally

From this directory, run:

```powershell
flutter pub get
flutter run -d web-server --web-port 8080
```

Then open `http://127.0.0.1:8080/`.

## Code layout

- `lib/features/`: dashboard, library, reader, drills, analytics, and settings
- `lib/data/`: offline passages, models, and local-storage repository
- `lib/state/`: app state and adaptive recommendation engine
- `test/`: adaptive scoring, persistence, and widget tests

The web host configuration is included. Android platform files are not
included in this checkout.

The GitHub Actions workflow builds and deploys the Flutter web app to
[GitHub Pages](https://spadm63801.github.io/SpeedRead-Trainer/) on pushes to
`main`. Set the repository's Pages source to **GitHub Actions** in Settings >
Pages if the deployment workflow is not already selected.
