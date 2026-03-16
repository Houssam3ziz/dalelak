import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/user_preferences.dart';
import '../model/user_profile_data.dart';
import 'profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;

  static const String _keyPreferences = 'user_preferences';
  static String _profileKey(String uid) => 'user_profile_$uid';

  @override
  Future<UserPreferences> getPreferences() async {
    final json = _prefs.getString(_keyPreferences);
    if (json == null) return const UserPreferences();
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return UserPreferences.fromJson(map);
    } catch (_) {
      return const UserPreferences();
    }
  }

  @override
  Future<void> savePreferences(UserPreferences prefs) async {
    await _prefs.setString(_keyPreferences, jsonEncode(prefs.toJson()));
  }

  @override
  Future<UserProfileData?> getProfile(String uid) async {
    final json = _prefs.getString(_profileKey(uid));
    if (json == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return UserProfileData.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveProfile(String uid, UserProfileData profile) async {
    await _prefs.setString(_profileKey(uid), jsonEncode(profile.toJson()));
  }
}
