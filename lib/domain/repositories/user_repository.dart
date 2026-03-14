import '../entities/user_profile.dart';

abstract class UserRepository {
  Future<UserProfile> getUserProfile(String userId);
  Future<void> saveUserProfile(String userId, UserProfile profile);
  Future<void> addAllergy(String userId, String allergy);
  Future<void> removeAllergy(String userId, String allergy);
  Future<void> updateName(String userId, String name);
}
