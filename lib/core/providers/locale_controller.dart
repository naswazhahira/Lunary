import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends ChangeNotifier {
  static const _prefsKey = 'app_language';
  static const supportedCodes = ['en', 'id'];
  static String currentCode = 'en';

  String _code = 'en';
  String get code => _code;
  Locale get locale => Locale(_code);

  /// Dipanggil sekali di main() sebelum runApp.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    if (saved != null && supportedCodes.contains(saved)) {
      _code = saved;
    } else {
      // Pertama kali dibuka: ikuti bahasa HP (id -> Indonesia, selain itu Inggris)
      final device = ui.PlatformDispatcher.instance.locale.languageCode;
      _code = supportedCodes.contains(device) ? device : 'en';
    }
    currentCode = _code;
  }

  Future<void> setLanguage(String code) async {
    if (!supportedCodes.contains(code) || code == _code) return;
    _code = code;
    currentCode = code;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, code);
  }
}