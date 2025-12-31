
abstract class AuthLocalDataSource {
  /// Cache UserModel (as JSON) locally
  Future<void> cacheUser(String userJson);

  /// Retrieve cached user (returns null if not found)
  Future<String?> getCachedUser();

  /// Remove cached user (used when logout)
  Future<void> clearCachedUser();

  /// Cache last used email (optional UX enhancement)
  Future<void> cacheLastEmail(String email);

  /// Get last used email
  Future<String?> getLastEmail();


  Future<bool>hasSeenOnboarding();
    Future<void>seeOnboarding(bool seen);

}
