import 'package:shared_preferences/shared_preferences.dart';
import 'package:hossam_templete_for_apps/Feature/Home/Features/PatientTrack/Settings/Logic/repo/patient_settings_repo.dart';

class PatientSettingsRepoImplementation implements PatientSettingsRepo {
  static const String _notifKey = 'settings_notifications_enabled';
  static const String _darkModeKey = 'settings_dark_mode';
  static const String _langKey = 'settings_language';

  @override
  Future<Map<String, dynamic>> getSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'notifications': prefs.getBool(_notifKey) ?? true,
      'darkMode': prefs.getBool(_darkModeKey) ?? false,
      'language': prefs.getString(_langKey) ?? 'English',
    };
  }

  @override
  Future<void> saveSettings(Map<String, dynamic> settings) async {
    final prefs = await SharedPreferences.getInstance();
    if (settings.containsKey('notifications')) {
      await prefs.setBool(_notifKey, settings['notifications'] as bool);
    }
    if (settings.containsKey('darkMode')) {
      await prefs.setBool(_darkModeKey, settings['darkMode'] as bool);
    }
    if (settings.containsKey('language')) {
      await prefs.setString(_langKey, settings['language'] as String);
    }
  }
}
