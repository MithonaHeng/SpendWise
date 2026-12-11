import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AppStorage {
  AppStorage._();

  static const _onboardingKey = 'onboarding_completed';
  static const _accessTokenKey = 'access_token';

  static const _secureStorage = FlutterSecureStorage();

  // SharedPreferences
  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  static Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  // Secure storage
  static Future<bool> isAuthenticated() async {
    final token = await _secureStorage.read(key: _accessTokenKey);

    return token != null && token.isNotEmpty;
  }

  static Future<void> saveAccessToken(String token) async {
    await _secureStorage.write(key: _accessTokenKey, value: token);
  }

  static Future<void> logout() async {
    await _secureStorage.delete(key: _accessTokenKey);
  }
}
