import '../model/user_preferences.dart';
import '../model/user_profile_data.dart';

abstract class ProfileRepository {
  Future<UserPreferences> getPreferences();
  Future<void> savePreferences(UserPreferences prefs);

  Future<UserProfileData?> getProfile(String uid);
  Future<void> saveProfile(String uid, UserProfileData profile);
}
