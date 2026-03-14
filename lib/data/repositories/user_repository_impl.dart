import '../../domain/entities/user_profile.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/local/user_preferences.dart';

class UserRepositoryImpl implements UserRepository {
  final UserPreferences _prefs;

  UserRepositoryImpl(this._prefs);

  @override
  Future<UserProfile> getUserProfile(String userId) {
    return _prefs.getUserProfile(userId);
  }

  @override
  Future<void> saveUserProfile(String userId, UserProfile profile) {
    return _prefs.saveUserProfile(userId, profile);
  }

  @override
  Future<void> addAllergy(String userId, String allergy) {
    return _prefs.addAllergy(userId, allergy);
  }

  @override
  Future<void> removeAllergy(String userId, String allergy) {
    return _prefs.removeAllergy(userId, allergy);
  }

  @override
  Future<void> updateName(String userId, String name) {
    return _prefs.updateName(userId, name);
  }
}
