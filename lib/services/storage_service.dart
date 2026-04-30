import 'package:shared_preferences/shared_preferences.dart';

class StorageService {

  static Future<void> saveFerritin(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('ferritin', value);
  }

  static Future<int> getFerritin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('ferritin') ?? 0;
  }

  static Future<void> saveDoctorVisit(bool visited) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('doctor', visited);
  }

  static Future<bool> getDoctorVisit() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('doctor') ?? false;
  }
}