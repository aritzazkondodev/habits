# AI Agent Instructions for Habits Flutter Project

## Project Architecture

This Flutter project follows a clean architecture pattern with clear separation of concerns:

### Directory Structure
```
lib/
├── config/        # App-wide configuration (routing, themes)
├── domain/        # Business logic and contracts
│   ├── datasources/
│   ├── entities/
│   └── repositories/
├── infrastructure/# Implementation of domain contracts
│   ├── datasources/
│   └── repositories/
├── presentation/ # UI layer
│   ├── screens/
│   ├── views/
│   └── widgets/
└── providers/    # State management with Riverpod
```

### Key Architectural Patterns

1. **Clean Architecture**:
   - Domain layer defines contracts (`LocalStorageDatasource`, etc.)
   - Infrastructure layer implements these contracts
   - Presentation layer consumes repositories through providers

2. **State Management**:
   - Uses Flutter Riverpod for dependency injection and state management
   - Providers are centralized in the `providers/` directory

3. **Local Storage**:
   - Uses Isar database for local storage
   - Implementation in `infrastructure/datasources/isar_datasource.dart`

## Development Workflow

### Setup
```bash
flutter pub get
flutter pub run build_runner build  # Generate Isar models
```

### Key Dependencies
- `flutter_riverpod`: State management
- `go_router`: Navigation
- `isar`: Local database
- `build_runner`: Code generation

## Conventions

1. **File Naming**:
   - Screens: `*_screen.dart`
   - Views: `*_view.dart`
   - Widgets: Prefixed with `custom_` when they're reusable components

2. **Repository Pattern**:
   - Abstract classes in `domain/`
   - Implementations in `infrastructure/`
   - Always use dependency injection through providers

3. **Navigation**:
   - Centralized routing in `config/router/app_router.dart`
   - Use GoRouter for all navigation