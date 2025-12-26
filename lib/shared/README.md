# Shared

Reusable components shared across multiple features.

## Structure

- **widgets/** - Reusable UI components used across features
  - Custom buttons, text fields, cards
  - Loading indicators, dialogs
  - Common UI patterns

- **models/** - Shared data models used by multiple features
  - Common response wrappers
  - Shared DTOs
  - Cross-feature entities

- **extensions/** - Dart extensions for common types
  - String extensions
  - DateTime extensions
  - BuildContext extensions

## Purpose

The shared layer contains:
- Components used by 2+ features
- Generic UI widgets without feature-specific logic
- Common data models
- Utility extensions

## Guidelines

### When to add to shared:
- Component is used by multiple features
- Widget has no feature-specific business logic
- Model represents cross-cutting concerns

### When NOT to add to shared:
- Component is feature-specific
- Only used in one place
- Tightly coupled to a specific feature's logic

## Usage

Import shared components:
```dart
import 'package:fittr_app/shared/widgets/custom_button.dart';
import 'package:fittr_app/shared/extensions/string_extensions.dart';
```
