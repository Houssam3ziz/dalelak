import 'package:shared_preferences/shared_preferences.dart';

import 'onboarding_repository.dart';

const String _keyOnboardingCompleted = 'onboarding_completed';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<bool> hasCompletedOnboarding() async {
    return _prefs.getBool(_keyOnboardingCompleted) ?? false;
  }

  @override
  Future<void> setOnboardingCompleted() async {
    await _prefs.setBool(_keyOnboardingCompleted, true);
  }
}
