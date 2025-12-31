import 'package:amltha_ablak/shared/services/local_storage_service.dart';
import 'package:injectable/injectable.dart';
import 'auth_local_data_source.dart';

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorageService prefs;

  const AuthLocalDataSourceImpl(this.prefs);

  static const _cachedUserKey = 'CACHED_USER';
  static const _lastEmailKey = 'LAST_EMAIL';
  static const _onboardingSeenKey = 'onboarding_seen';

  @override
  Future<void> cacheUser(String userJson) async {
    await prefs.setString(_cachedUserKey, userJson);
  }

  @override
  Future<String?> getCachedUser() async {
    return prefs.getString(_cachedUserKey);
  }

  @override
  Future<void> clearCachedUser() async {
    await prefs.remove(_cachedUserKey);
  }

  @override
  Future<void> cacheLastEmail(String email) async {
    await prefs.setString(_lastEmailKey, email);
  }

  @override
  Future<String?> getLastEmail() async {
    return  await prefs.getString(_lastEmailKey);
  }

  @override
  Future<void> seeOnboarding(bool seen) async {
    return await  prefs.setBool(_onboardingSeenKey, seen);
  }

   @override
     Future<bool> hasSeenOnboarding() async {
    return await prefs.getBool(_onboardingSeenKey) ?? false;
  }
}
