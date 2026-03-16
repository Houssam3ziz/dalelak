abstract class OnboardingRepository {
  Future<bool> hasCompletedOnboarding();
  Future<void> setOnboardingCompleted();
}
