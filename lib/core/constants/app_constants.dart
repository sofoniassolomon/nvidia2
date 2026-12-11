class AppConstants {
  static const String appName = 'DigiHealth';
  static const String apiBaseUrl = 'http://10.0.2.2:8000/api'; // Android emulator localhost
  static const String wsBaseUrl = 'ws://10.0.2.2:8000/ws';

  static const Duration tokenRefreshThreshold = Duration(minutes: 5);
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetryAttempts = 3;

  static const String storageAccessToken = 'access_token';
  static const String storageRefreshToken = 'refresh_token';
  static const String storageUserData = 'user_data';
  static const String storageThemeMode = 'theme_mode';
  static const String storagePalette = 'palette';
  static const String storageLanguage = 'language';
  static const String storageBiometricEnabled = 'biometric_enabled';
  static const String storageOnboardingComplete = 'onboarding_complete';

  static const List<String> supportedLanguages = ['en', 'am', 'om', 'ti'];
  static const Map<String, String> languageNames = {
    'en': 'English',
    'am': 'አማርኛ',
    'om': 'Afaan Oromoo',
    'ti': 'ትግርኛ',
  };

  static const String emergencyNumber = '907';
  static const int slotMinutes = 30;
  static const int paymentHoldMinutes = 15;
  static const int ratingMinVideoMinutes = 20;
}