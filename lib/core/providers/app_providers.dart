import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../constants/app_constants.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be initialized');
});

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device),
  );
});

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref.read(sharedPreferencesProvider));
});

final paletteProvider = StateNotifierProvider<PaletteNotifier, String>((ref) {
  return PaletteNotifier(ref.read(sharedPreferencesProvider));
});

final languageProvider = StateNotifierProvider<LanguageNotifier, String>((ref) {
  return LanguageNotifier(ref.read(sharedPreferencesProvider));
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final SharedPreferences _prefs;
  static const _key = AppConstants.storageThemeMode;

  ThemeModeNotifier(this._prefs) : super(_loadThemeMode(_prefs));

  static ThemeMode _loadThemeMode(SharedPreferences prefs) {
    final value = prefs.getString(_key);
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _prefs.setString(_key, mode.name);
  }

  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await setThemeMode(newMode);
  }
}

class PaletteNotifier extends StateNotifier<String> {
  final SharedPreferences _prefs;
  static const _key = AppConstants.storagePalette;

  PaletteNotifier(this._prefs) : super(_prefs.getString(_key) ?? 'ember');

  Future<void> setPalette(String palette) async {
    state = palette;
    await _prefs.setString(_key, palette);
  }
}

class LanguageNotifier extends StateNotifier<String> {
  final SharedPreferences _prefs;
  static const _key = AppConstants.storageLanguage;

  LanguageNotifier(this._prefs) : super(_prefs.getString(_key) ?? 'en');

  Future<void> setLanguage(String language) async {
    if (AppConstants.supportedLanguages.contains(language)) {
      state = language;
      await _prefs.setString(_key, language);
    }
  }
}