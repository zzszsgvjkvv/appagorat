import 'dart:ui';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
const String languagecach = "languagecode";

const Color errorcolorth = Color.fromARGB(255, 244, 234, 234);
const Color primarycolor = Color(0xFF01695B);
const Color colorTutorialOverlay= Color.fromARGB(255,7, 192, 167);
// const Color.fromARGB(255, 239, 50, 2)

const Color secondarycolor = Color.fromARGB(255, 255, 243, 203);
const Color grycolor = Color.fromARGB(255, 174, 174, 174);
const Color grycolor2 = Color.fromARGB(255, 217, 217, 217);
const Color grycolor4 = Color.fromARGB(255, 248, 248, 248);

const Color grycolor3 = Color.fromARGB(255, 237, 237, 237);

const Color colornotisme = Color.fromARGB(255, 255, 208, 49);
const Color colornotismechat = Color.fromARGB(255, 255, 249, 229);
const Color colored = Color.fromARGB(255, 178, 0, 0);
const Color coloredAddconsulation = Color.fromARGB(255, 239, 50, 2);
const Color colored1 = Color.fromARGB(255, 255, 41, 17);

const Color thcolor = Color.fromARGB(255, 255, 208, 49);

const Color colorisme = Color.fromARGB(255, 230, 255, 251);

const Color lodingcolors = Color.fromARGB(255, 255, 255, 255);

class AppLocalizatons {
  final Locale? locale;

  AppLocalizatons({required this.locale});
  static AppLocalizatons? of(BuildContext context) {
    return Localizations.of<AppLocalizatons>(context, AppLocalizatons);
  }

  static const LocalizationsDelegate<AppLocalizatons> delegates =
      _AppLocalizatonsdelegate();
  late Map<String, String> localizationString;
  Future loadjsonlanguage() async {
    String jsonstring = await rootBundle.loadString(
      "assets/language/${locale!.languageCode}.json",
    );
    Map<String, dynamic> jsonmap = json.decode(jsonstring);
    localizationString = jsonmap.map(
      (key, value) => MapEntry(key, value.toString()),
    );
  }

  String translate(String key) => localizationString[key] ?? key;
}

class _AppLocalizatonsdelegate extends LocalizationsDelegate<AppLocalizatons> {
  const _AppLocalizatonsdelegate();
  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizatons> load(Locale locale) async {
    AppLocalizatons appLocalizatons = AppLocalizatons(locale: locale);
    await appLocalizatons.loadjsonlanguage();
    return appLocalizatons;
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizatons> old) {
    return false;
  }
}

Locale? funlocaleResolutionCallback(
  Locale? devicelocales,
  Iterable<Locale> supportedLocales,
) {
  for (var local in supportedLocales) {
    if (devicelocales != null &&
        local.languageCode == devicelocales.languageCode) {
      return devicelocales;
    }
  }
  return supportedLocales.first;
}

Iterable<LocalizationsDelegate<dynamic>> localizationsDelegate = [
  AppLocalizatons.delegates,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate, //di
  GlobalCupertinoLocalizations.delegate,
];

String getDeviceLanguage() {
  return PlatformDispatcher.instance.locale.languageCode;
}

class Languagecahed {
  final String _languagecach = "languagecode";
  Future<void> cachelanguagecode(String languagecode) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    sharedPreferences.setString(_languagecach, languagecode);
  }

  Future<String> getlanguagecode() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    final String? languagecode = sharedPreferences.getString(
      _languagecach,
    ); //languagecode
    if (languagecode != null) {
      return languagecode;
    } else {
      if (getDeviceLanguage() == "ar") {
        cachelanguagecode("ar");
      } else {
        cachelanguagecode("en");
      }

      return getDeviceLanguage();
    }
  }
}

extension NullableStringExtension on String {
  String tr(BuildContext context) {
    return AppLocalizatons.of(context)!.translate(this);
  }
}


class AppColors {
  AppColors._();

  static const primary = Color(0xFF01695B);

  static const primaryLight = Color(0xFF2D8C7F);
  static const primaryDark = Color(0xFF014D42);

  static const success = Color(0xFF4CAF50);
  static const error = Color(0xFFE53935);
  static const warning = Color(0xFFFFA000);

  static const white = Colors.white;
  static const black = Colors.black;
}


class AppTheme {
  static ThemeData lightTheme = ThemeData(
    fontFamily: 'Montserrat',
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: primarycolor,
      selectionColor: primarycolor,
      selectionHandleColor: primarycolor,
    ),

    useMaterial3: true,
    primaryColor: primarycolor,
    scaffoldBackgroundColor: Colors.white,
    // fontFamily:

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
    ),
  );
}