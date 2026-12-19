# Flutter Todo App

A simple 2-screen todo app built with Flutter to practise theme setting, routing,
navigation, state management and animation.

## Features
- Add, check off and delete todos
- Light / dark theme toggle (applies to both screens)
- Fade-in and colour-change animations

## How to run
```bash
flutter pub get
flutter run -d chrome
```

## How the requirements are met

| Requirement | Where | How |
|---|---|---|
| Theme setting | `lib/theme/app_theme.dart`, `lib/main.dart` | `theme` + `darkTheme`, switched with `themeMode` |
| Routing | `lib/routes/app_routes.dart` | Named routes `'/'` and `'/add'` |
| Navigation | `home_screen.dart`, `add_screen.dart` | `Navigator.pushNamed` and `Navigator.pop` |
| State management | `lib/providers/todo_provider.dart` | Provider with `ChangeNotifier` and `notifyListeners()` |
| Animation | `lib/widgets/todo_tile.dart` | `TweenAnimationBuilder` (fade in), `AnimatedContainer` (colour change) |

## Project structure
```
lib/
├── main.dart
├── models/todo.dart
├── providers/todo_provider.dart
├── theme/app_theme.dart
├── routes/app_routes.dart
├── screens/home_screen.dart
├── screens/add_screen.dart
└── widgets/todo_tile.dart
```

## AI Usage Statement

**Tool used:** Claude (Anthropic).

**What AI was used for:**
- Generating the first version of the code and splitting it into folders by category
- Explaining Flutter concepts (Provider, routing, animations) so I could understand them
- Helping me fix setup errors (installing the `provider` package, VS Code issues)

**What I did myself:**
- Set up the Flutter project and ran the app in VS Code
- Installed dependencies, fixed errors and tested every feature (add, check, delete, theme switch, navigation)
- Read through the code so I can explain each part

**Justification:** I am new to Flutter and had limited time, so I used AI as a
learning and debugging aid, similar to a tutor, to get a working structure
quickly. I used it to understand the code, not just to copy it, and I can
explain how each requirement is implemented.
