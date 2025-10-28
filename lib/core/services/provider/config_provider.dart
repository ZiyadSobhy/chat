import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfigProvider extends ChangeNotifier {
  ConfigProvider(){
    getTheme();
    getToken();
  }
  ThemeMode currentTheme = ThemeMode.light;

  bool get isLightTheme => currentTheme == ThemeMode.light;

  bool get isDarkTheme => currentTheme == ThemeMode.dark;

  Future<void> saveTheme() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    if (currentTheme == ThemeMode.light) {
      await preferences.setString('theme', 'light');
    }
    else{
      await preferences.setString('theme', 'dark');
    }

  }

  Future<void> getTheme() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    final theme = preferences.getString('theme');
    if (theme == 'light') {
      currentTheme = ThemeMode.light;
    } else {
      currentTheme = ThemeMode.dark;
    }
    notifyListeners();
  }

  void changeTheme(ThemeMode newTheme) {
    if (newTheme == currentTheme) return;
    currentTheme = newTheme;
    saveTheme();
    log(currentTheme.toString());

    notifyListeners();
  }

 static Future<void> saveToken(String token) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString('token', token);
  }

 static Future<String> getToken() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString('token') ?? '';
  }
}
