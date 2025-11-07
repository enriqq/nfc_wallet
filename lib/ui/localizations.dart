import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalizations {
  final Locale locale;

  static const localizationsDelegates = [
    AppLocalizationsDelegate(),
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _localizedValues = {
    'en': {
      'home': 'Home',
      'history': 'History',
      'profile': 'Profile',
      'search': 'Search',
      'categories': 'Categories',
      'school': 'School',
      'work': 'Work',
      'bank': 'Bank',
      'all': 'All',
      'darkMode': 'Dark Mode',
      'language': 'Language',
      'helpSupport': 'Help & Support',
      'signOut': 'Sign Out',
      'editProfile': 'Edit Profile',
      'notifications': 'Notifications',
      'filterBy': 'Filter by',
      'selectDateRange': 'Select date range',
      'clearFilters': 'Clear filters',
      'today': 'Today',
      'yesterday': 'Yesterday',
      'thisWeek': 'This week',
      'thisMonth': 'This month',
    },
    'es': {
      'home': 'Inicio',
      'history': 'Historial',
      'profile': 'Perfil',
      'search': 'Buscar',
      'categories': 'Categorías',
      'school': 'Escuela',
      'work': 'Trabajo',
      'bank': 'Banco',
      'all': 'Todas',
      'darkMode': 'Modo Oscuro',
      'language': 'Idioma',
      'helpSupport': 'Ayuda y Soporte',
      'signOut': 'Cerrar Sesión',
      'editProfile': 'Editar Perfil',
      'notifications': 'Notificaciones',
      'filterBy': 'Filtrar por',
      'selectDateRange': 'Seleccionar rango de fechas',
      'clearFilters': 'Limpiar filtros',
      'today': 'Hoy',
      'yesterday': 'Ayer',
      'thisWeek': 'Esta semana',
      'thisMonth': 'Este mes',
    },
  };

  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get history => _localizedValues[locale.languageCode]!['history']!;
  String get profile => _localizedValues[locale.languageCode]!['profile']!;
  String get search => _localizedValues[locale.languageCode]!['search']!;
  String get categories =>
      _localizedValues[locale.languageCode]!['categories']!;
  String get school => _localizedValues[locale.languageCode]!['school']!;
  String get work => _localizedValues[locale.languageCode]!['work']!;
  String get bank => _localizedValues[locale.languageCode]!['bank']!;
  String get all => _localizedValues[locale.languageCode]!['all']!;
  String get darkMode => _localizedValues[locale.languageCode]!['darkMode']!;
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get helpSupport =>
      _localizedValues[locale.languageCode]!['helpSupport']!;
  String get signOut => _localizedValues[locale.languageCode]!['signOut']!;
  String get editProfile =>
      _localizedValues[locale.languageCode]!['editProfile']!;
  String get notifications =>
      _localizedValues[locale.languageCode]!['notifications']!;
  String get filterBy => _localizedValues[locale.languageCode]!['filterBy']!;
  String get selectDateRange =>
      _localizedValues[locale.languageCode]!['selectDateRange']!;
  String get clearFilters =>
      _localizedValues[locale.languageCode]!['clearFilters']!;
  String get today => _localizedValues[locale.languageCode]!['today']!;
  String get yesterday => _localizedValues[locale.languageCode]!['yesterday']!;
  String get thisWeek => _localizedValues[locale.languageCode]!['thisWeek']!;
  String get thisMonth => _localizedValues[locale.languageCode]!['thisMonth']!;
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'es'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
