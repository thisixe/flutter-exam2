import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../domain/entities/user_profile.dart';

class UserPreferences {
  static const String _nameKey = 'user_name';
  static const String _allergiesKey = 'user_allergies';

  final SharedPreferences _prefs;

  UserPreferences(this._prefs);

  String _getKey(String userId, String key) => '${userId}_$key';

  Future<UserProfile> getUserProfile(String userId) async {
    final name = _prefs.getString(_getKey(userId, _nameKey)) ?? '';
    final allergiesJson = _prefs.getString(_getKey(userId, _allergiesKey));
    List<String> allergies = [];

    if (allergiesJson != null) {
      try {
        allergies = List<String>.from(jsonDecode(allergiesJson));
      } catch (_) {}
    }

    return UserProfile(name: name, allergies: allergies);
  }

  Future<void> saveUserProfile(String userId, UserProfile profile) async {
    await _prefs.setString(_getKey(userId, _nameKey), profile.name);
    await _prefs.setString(_getKey(userId, _allergiesKey), jsonEncode(profile.allergies));
  }

  Future<void> updateName(String userId, String name) async {
    await _prefs.setString(_getKey(userId, _nameKey), name);
  }

  Future<void> addAllergy(String userId, String allergy) async {
    final profile = await getUserProfile(userId);
    if (!profile.allergies.contains(allergy)) {
      final updated = List<String>.from(profile.allergies)..add(allergy);
      await _prefs.setString(_getKey(userId, _allergiesKey), jsonEncode(updated));
    }
  }

  Future<void> removeAllergy(String userId, String allergy) async {
    final profile = await getUserProfile(userId);
    final updated = List<String>.from(profile.allergies)..remove(allergy);
    await _prefs.setString(_getKey(userId, _allergiesKey), jsonEncode(updated));
  }
}
