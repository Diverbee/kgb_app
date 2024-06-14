import 'package:flutter/material.dart';
import 'package:kgb/localization/localizations.dart';

class StringUtils {
  static String translate(BuildContext context, String id) {
    AppLocalizations? localizations = AppLocalizations.of(context);
    return localizations!.translate(id) ?? id;
  }

  static String noData(BuildContext context) {
    AppLocalizations? localizations = AppLocalizations.of(context);
    return localizations!.translate("no_data") ?? "no_data";
  }
}
