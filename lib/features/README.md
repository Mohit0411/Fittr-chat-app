# Features

Feature-based modules following Clean Architecture principles.

## Structure

Each feature is self-contained and organized into three layers:

### 1. Data Layer (`data/`)
- **models/** - Data models and DTOs (Data Transfer Objects)
- **repositories/** - Repository implementations for data operations
- Handles API calls, local storage, and data transformations

### 2. Domain Layer (`domain/`)
- **entities/** - Business entities and domain models
- **use_cases/** - Business logic and use cases (future)
- Core business logic independent of external dependencies

### 3. Presentation Layer (`presentation/`)
- **bloc/** - BLoC state management (events, states, blocs)
- **screens/** - Full-screen UI components
- **widgets/** - Feature-specific reusable widgets

## Current Features

### auth/
Authentication and user management:
- User login and registration
- JWT token management
- Profile management
- Session handling

## Adding New Features

When creating a new feature:
1. Create the feature directory: `lib/features/{feature_name}/`
2. Add all three layers: `data/`, `domain/`, `presentation/`
3. Follow the same structure as existing features
4. Keep features independent and self-contained

## Usage

Import features by their full path:
```dart
import 'package:fittr_app/features/auth/presentation/screens/login_screen.dart';
```
