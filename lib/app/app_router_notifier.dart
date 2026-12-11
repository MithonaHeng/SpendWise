import 'package:flutter/foundation.dart';

class AppRouterNotifier extends ChangeNotifier {
  bool isInitialized = false;
  bool hasSeenOnboarding = false;
  bool isAuthenticated = false;

  void initialize({
    required bool onboardingCompleted,
    required bool authenticated,
  }) {
    hasSeenOnboarding = onboardingCompleted;
    isAuthenticated = authenticated;
    isInitialized = true;
    notifyListeners();
  }

  void completeOnboarding() {
    hasSeenOnboarding = true;
    notifyListeners();
  }

  void login() {
    isAuthenticated = true;
    notifyListeners();
  }

  void logout() {
    isAuthenticated = false;
    notifyListeners();
  }
}
