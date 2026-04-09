import 'package:shared_preferences/shared_preferences.dart';

enum SanctuaryTheme { light, dark }

class ThemeRepository {
  static const String _themeKey = 'sanctuary_theme';
  final SharedPreferences _prefs;

  ThemeRepository(this._prefs);

  SanctuaryTheme get theme {
    final value = _prefs.getString(_themeKey);
    return SanctuaryTheme.values.firstWhere(
      (e) => e.toString() == value,
      orElse: () => SanctuaryTheme.light,
    );
  }

  Future<void> setTheme(SanctuaryTheme theme) async {
    await _prefs.setString(_themeKey, theme.toString());
  }
}
