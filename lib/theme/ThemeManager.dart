import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeManager extends ChangeNotifier{
  bool _isDark = false;

  ThemeManager(){
    getTheme();
  }

  void toggleTheme() async {
    _isDark = !_isDark; // true bo'sa false'ga, false bo'sa true'ga
    notifyListeners();

    // appdan chiqib, kirsa ham o'zgarish saqlanadi
    final miya = await SharedPreferences.getInstance();
    await miya.setBool('_isDark', _isDark);
  }

  void getTheme() async {
    final miya = await SharedPreferences.getInstance();
    _isDark = await miya.getBool('_isDark') ?? false;
    notifyListeners();
  }
}
