import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  // Save user name
  Future<void> saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('userName', name);
  }

  // Load saved user name
  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('userName');
  }
}
