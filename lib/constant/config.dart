import 'package:flutter/material.dart';

class ConnectionConfig {
  static const String baseUrl = "http://103.50.205.111";
  static const String port = "8000";
  static const String mediaUrl = "$baseUrl:$port/media/";
  static const String api = "$baseUrl:$port/graphql/";
}

mixin AppRoutes {
  static const home = "/";
  static const login = "/login";
  static const formPage = "/form_page";
}

mixin ValidatorRegex {
  static const String email = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String password = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d]{8,}$';
  static const String mongoliaPhone = r'^[6-9][0-9]{7}$';
  static const String koreanPhone = r'^\d{2,4}-?\d{2,4}-?\d{2,4}$';
}

mixin SKIcons {
  static const home = "assets/icon/home.svg";
  static const burgerMenu = "assets/icon/burger_menu.svg";
  static const saved = "assets/icon/saved.svg";
}

mixin SKImages {
  static const logo = 'assets/logo.png';
  static const leftBottom = 'assets/png/left_bottom.png';
  static const rightTop = 'assets/png/right_top.png';
  static const loadingGIF = "assets/gif/loading.gif";
}

mixin LanguageTypes {
  static const Locale mongolia = Locale('mn');
  static const Locale korean = Locale('ko');
  static const Locale english = Locale('en');
}

enum ThemeModeOption {
  light,
  dark,
  system,
}

enum FileTypeOptions {
  video,
  pdf,
  audio,
  image,
}

enum AddressStatus {
  self,
  rent,
  parents,
}

enum DriverLicence {
  a,
  b,
  c,
  d,
  e,
  m,
  none,
}

enum SkillSelect {
  good,
  medium,
  bad,
}
