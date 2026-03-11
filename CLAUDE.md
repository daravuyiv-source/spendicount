# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Spendicount is a Flutter mobile app (iOS & Android) for expense tracking. Dart SDK >=3.0.0 <4.0.0, Material 3 design with a deepPurple color scheme.

## Commands

```bash
# Run the app
flutter run

# Run all tests
flutter test

# Run a single test file
flutter test test/widget_test.dart

# Analyze code (lint)
flutter analyze

# Get dependencies
flutter pub get
```

## Architecture

- **Entry point**: `lib/main.dart` — `SpendicountApp` widget, configures theme and routes to `SplashScreen`
- **Screens**: `lib/screens/` — `SplashScreen` (2s timed splash → navigates to `HomeScreen`), `HomeScreen` (main UI)
- **Navigation**: Uses imperative `Navigator.pushReplacement` (no named routes or router package yet)
- **State management**: None currently — vanilla StatelessWidget/StatefulWidget

## Lint Rules

Configured in `analysis_options.yaml` (extends `package:flutter_lints/flutter.yaml`):
- `prefer_const_constructors: true`
- `prefer_const_declarations: true`
- `avoid_print: true`

Use `const` constructors and declarations wherever possible. Use logging instead of `print()`.

## Code Style

- Use comments sparingly. Only comment complex code.

## Note

The existing `test/widget_test.dart` references `MyApp` which no longer exists (app class is `SpendicountApp`). The test needs updating.
