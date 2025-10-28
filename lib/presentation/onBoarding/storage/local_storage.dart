import 'package:shared_preferences/shared_preferences.dart';

class OnboardingStorage {
 static Future<void> saveOnboardingCompleted() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding', true);
  }

 static Future<bool> isOnboardingCompleted() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
   return prefs.getBool('onboarding') ?? false;

  }
}
