import 'package:shared_preferences/shared_preferences.dart';

class SharedpreferenceHelper {
  SharedpreferenceHelper._();

  static const String _themeKey = 'theme_mode';

  /// Save theme
  static Future<void> saveTheme(int themeIndex) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, themeIndex);
  }

  /// Load theme
  static Future<int?> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_themeKey);
  }

}
