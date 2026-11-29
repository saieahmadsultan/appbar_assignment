# AppBar Assignment (Flutter)

Customized `AppBar` using the official Flutter docs.

## Features implemented

| Task | Property | Implementation |
|------|----------|----------------|
| Title & alignment | `title`, `centerTitle` | "My Store", white, bold, size 22, centered |
| Leading widget | `leading` | Menu `IconButton` (opens a Drawer) |
| Action buttons | `actions` | Search + Notifications `IconButton`s, each prints to console and shows a SnackBar |
| Styling | `backgroundColor`, `iconTheme`, `actionsIconTheme`, `foregroundColor` | Deep purple bar with white icons/text for contrast |
| Elevation | `elevation`, `shadowColor` | Live slider (0-16) and shadow color picker |
| Bonus | `shape`, `toolbarHeight` | `RoundedRectangleBorder` bottom corners (switch) and height slider (56-120) |

## Run

```bash
flutter pub get
flutter run
```

## Structure

```
lib/
  main.dart
  screens/home_screen.dart
pubspec.yaml
```

## What I learned

- `elevation: 0` gives a flat modern look; 4-8 gives a visible shadow.
- In Material 3, `scrolledUnderElevation` also affects the shadow once content scrolls under the bar.
- `toolbarHeight` changes the bar height (default 56).
- `shape` with `RoundedRectangleBorder` rounds the bottom corners.
