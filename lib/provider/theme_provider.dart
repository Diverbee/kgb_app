import 'package:flutter/material.dart';
import 'package:kgb/constant/config.dart';
import 'package:nb_utils/nb_utils.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _currentTheme = ThemeMode.light;
  ThemeModeOption _themeModeOption = ThemeModeOption.system;

  ThemeMode get currentTheme => _currentTheme;
  ThemeModeOption get themeModeOption => _themeModeOption;

  void fetchTheme(BuildContext context) {
    String themeMode = getStringAsync('theme_mode');
    if (themeMode == ThemeModeOption.dark.name) {
      _themeModeOption = ThemeModeOption.dark;
    } else if (themeMode == ThemeModeOption.light.name) {
      _themeModeOption = ThemeModeOption.light;
    }
    _updateTheme(context);
  }

  void changeTheme(BuildContext context, ThemeModeOption option) {
    _themeModeOption = option;
    setValue('theme_mode', option.name);

    _updateTheme(context);
    notifyListeners();
  }

  void toggleTheme(BuildContext context) {
    if (_themeModeOption == ThemeModeOption.system) {
      _themeModeOption = ThemeModeOption.light;
      setValue('theme_mode', ThemeMode.light.name);
    } else if (_themeModeOption == ThemeModeOption.light) {
      _themeModeOption = ThemeModeOption.dark;
      setValue('theme_mode', ThemeModeOption.dark.name);
    } else {
      _themeModeOption = ThemeModeOption.system;
      setValue('theme_mode', ThemeModeOption.system.name);
    }

    _updateTheme(context);
    notifyListeners();
  }

  void _updateTheme(BuildContext context) {
    if (_themeModeOption == ThemeModeOption.system) {
      if (MediaQuery.platformBrightnessOf(context) == Brightness.dark) {
        _currentTheme = ThemeMode.dark;
      } else {
        _currentTheme = ThemeMode.light;
      }
    } else if (_themeModeOption == ThemeModeOption.light) {
      _currentTheme = ThemeMode.light;
    } else {
      _currentTheme = ThemeMode.dark;
    }
  }
}
