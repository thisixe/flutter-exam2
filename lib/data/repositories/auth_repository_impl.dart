import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SharedPreferences _prefs;
  static const String _userKey = 'current_user';
  static const String _allUsersKey = 'all_users_list';

  final _authStateController = StreamController<AppUser?>.broadcast();

  AuthRepositoryImpl(this._prefs) {
    _init();
  }

  void _init() {
    final userJson = _prefs.getString(_userKey);
    if (userJson != null) {
      try {
        final userData = jsonDecode(userJson);
        _authStateController.add(AppUser(
          id: userData['id'],
          email: userData['email'],
          name: userData['name'],
        ));
      } catch (_) {
        _authStateController.add(null);
      }
    } else {
      _authStateController.add(null);
    }
  }

  @override
  Future<AppUser?> getCurrentUser() async {
    final userJson = _prefs.getString(_userKey);
    if (userJson == null) return null;
    
    final userData = jsonDecode(userJson);
    return AppUser(
      id: userData['id'],
      email: userData['email'],
      name: userData['name'],
    );
  }

  @override
  AppUser? getCurrentUserSync() {
    final userJson = _prefs.getString(_userKey);
    if (userJson == null) return null;
    
    try {
      final userData = jsonDecode(userJson);
      return AppUser(
        id: userData['id'],
        email: userData['email'],
        name: userData['name'],
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<AppUser> login(String email, String password) async {
    // Simplified local login logic
    final usersJson = _prefs.getString(_allUsersKey) ?? '[]';
    final List<dynamic> users = jsonDecode(usersJson);
    
    final user = users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => throw Exception('Invalid email or password'),
    );

    final appUser = AppUser(
      id: user['id'],
      email: user['email'],
      name: user['name'],
    );

    await _prefs.setString(_userKey, jsonEncode({
      'id': appUser.id,
      'email': appUser.email,
      'name': appUser.name,
    }));

    _authStateController.add(appUser);
    return appUser;
  }

  @override
  Future<AppUser> register(String email, String password, String name) async {
    final usersJson = _prefs.getString(_allUsersKey) ?? '[]';
    final List<dynamic> users = jsonDecode(usersJson);

    if (users.any((u) => u['email'] == email)) {
      throw Exception('Email already exists');
    }

    final newUser = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'email': email,
      'password': password,
      'name': name,
    };

    users.add(newUser);
    await _prefs.setString(_allUsersKey, jsonEncode(users));

    return login(email, password);
  }

  @override
  Future<void> logout() async {
    await _prefs.remove(_userKey);
    _authStateController.add(null);
  }

  @override
  Stream<AppUser?> get onAuthStateChanged => _authStateController.stream;
}
