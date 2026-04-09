import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  static const String _onboardedKey = 'user_onboarded';
  static const String _userNameKey = 'user_name';
  static const String _userDesignationKey = 'user_designation';

  final SharedPreferences _prefs;

  AuthRepository(this._prefs);

  bool get isOnboarded => _prefs.getBool(_onboardedKey) ?? false;

  Future<void> setOnboarded(bool value) async {
    await _prefs.setBool(_onboardedKey, value);
  }

  String get userName => _prefs.getString(_userNameKey) ?? 'Julian';

  Future<void> setUserName(String name) async {
    await _prefs.setString(_userNameKey, name);
  }

  String get userDesignation =>
      _prefs.getString(_userDesignationKey) ?? 'Flow Architect';

  Future<void> setUserDesignation(String designation) async {
    await _prefs.setString(_userDesignationKey, designation);
  }

  String get userEmail => _prefs.getString('user_email') ?? 'demo@sanctuary.com';

  Future<void> setUserEmail(String email) async {
    await _prefs.setString('user_email', email);
  }

  String get userPassword => _prefs.getString('user_password') ?? 'password123';

  Future<void> setUserPassword(String password) async {
    await _prefs.setString('user_password', password);
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
