/// Frozen route names and paths shared across all OANYEH features.
abstract final class AppRoutes {
  static const String welcome = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyEmail = '/verify-email';

  static const String profileSetup = '/profile/setup';
  static const String profile = '/profile';
  static const String consents = '/profile/consents';

  static const String discovery = '/discovery';
  static const String matches = '/matches';

  static const String journey = '/journeys/:journeyId';
  static const String journeyTier = '/journeys/:journeyId/tiers/:tierNumber';
  static const String revelation =
      '/journeys/:journeyId/tiers/:tierNumber/revelation';

  static const String conversations = '/conversations';
  static const String chatThread = '/conversations/:conversationId';

  static const String safety = '/safety';
  static const String blockedUsers = '/safety/blocked';
  static const String report = '/safety/report';
  static const String deleteAccount = '/safety/delete-account';

  /// Public routes accessible without an active authenticated session.
  static const Set<String> publicPaths = <String>{
    welcome,
    login,
    register,
    verifyEmail,
  };

  static String journeyPath(String journeyId) => '/journeys/$journeyId';

  static String journeyTierPath(String journeyId, int tierNumber) =>
      '/journeys/$journeyId/tiers/$tierNumber';

  static String revelationPath(String journeyId, int tierNumber) =>
      '/journeys/$journeyId/tiers/$tierNumber/revelation';

  static String chatThreadPath(String conversationId) =>
      '/conversations/$conversationId';
}
