import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cambodia_travel_ai_mobile/services/token_storage.dart';

class LocaleNotifier extends StateNotifier<Locale> {
  final TokenStorage _storage;

  LocaleNotifier({TokenStorage? storage})
      : _storage = storage ?? TokenStorage.instance,
        super(const Locale('en')) {
    _loadSavedLocale();
  }

  Future<void> _loadSavedLocale() async {
    final code = await _storage.getLocale();
    if (code == 'km' || code == 'en') {
      state = Locale(code);
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (locale.languageCode != 'en' && locale.languageCode != 'km') return;
    state = locale;
    await _storage.saveLocale(locale.languageCode);
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>(
  (ref) => LocaleNotifier(),
);
