import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static const _userIdKey = 'user_id';
  static const _tokenKey = 'token';
  static const _guestKey = 'is_guest';
  static const _themeKey = 'app_theme';

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // USER
  static Future<void> setUserId(String id) async =>
      _prefs.setString(_userIdKey, id);

  static String? getUserId() => _prefs.getString(_userIdKey);

  // TOKEN
  static Future<void> setToken(String token) async =>
      _prefs.setString(_tokenKey, token);

  static String? getToken() => _prefs.getString(_tokenKey);

  // GUEST
  static Future<void> setGuest(bool value) async =>
      _prefs.setBool(_guestKey, value);

  static bool isGuest() => _prefs.getBool(_guestKey) ?? false;

  // THEME
  static Future<void> setTheme(String theme) async =>
      _prefs.setString(_themeKey, theme);

  static String getTheme() => _prefs.getString(_themeKey) ?? 'system';
}
