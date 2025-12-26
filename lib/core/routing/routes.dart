/// Application route constants
///
/// Centralized location for all route paths used in the application.
/// Use these constants instead of hardcoded strings for type safety.
abstract class Routes {
  // Auth routes
  /// Login screen route - /login
  static const String login = '/login';

  /// Registration screen route - /register
  static const String register = '/register';

  // Main routes
  /// Home/Splash screen route - /
  static const String home = '/';

  /// User profile screen route - /profile
  static const String profile = '/profile';

  // Future routes (placeholders for Phase 2+)
  /// Channel detail route - /channels/:id
  static const String channelDetail = '/channels/:id';
}
