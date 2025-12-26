# Core

Core contains shared functionality used across the entire application.

## Structure

- **routing/** - Navigation and route configuration using go_router
- **theme/** - Theme data, color palette, text styles, spacing constants
- **network/** - API client, HTTP interceptors, error handling
- **storage/** - Secure storage service for JWT tokens and sensitive data
- **di/** - Dependency injection setup using GetIt
- **utils/** - Utility functions and helpers
- **constants/** - Application-wide constants

## Purpose

The core layer provides essential services and configurations that are:
- Independent of any specific feature
- Reusable across multiple features
- Critical to the app's infrastructure
- Shared across the entire codebase

## Usage

Import core modules only when needed:
```dart
import 'package:fittr_app/core/theme/app_theme.dart';
import 'package:fittr_app/core/di/injection.dart';
```
