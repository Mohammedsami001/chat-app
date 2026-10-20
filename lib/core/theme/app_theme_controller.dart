import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_theme_mode.dart';

/// Reactive controller managing the active application color theme and
/// persisting the user's choice to local storage via [SharedPreferences].
class AppThemeController extends ChangeNotifier {
  AppThemeController._();

  /// Shared singleton instance used across the application.
  static final AppThemeController instance = AppThemeController._();

  /// SharedPreferences key for the persisted theme mode identifier.
  static const String themePrefKey = 'app_theme_mode';

  AppThemeMode _currentTheme = AppThemeMode.espresso;
  SharedPreferences? _prefs;
  bool _isInitialized = false;

  /// The currently active theme mode.
  AppThemeMode get currentTheme => _currentTheme;

  /// Whether the controller has finished loading preferences.
  bool get isInitialized => _isInitialized;

  /// Initializes the controller by restoring the saved theme from [prefs]
  /// or from disk via [SharedPreferences.getInstance].
  ///
  /// Falls back safely to [AppThemeMode.espresso] if no preference exists
  /// or if the stored identifier is unrecognized.
  Future<void> init({SharedPreferences? prefs}) async {
    try {
      _prefs = prefs ?? await SharedPreferences.getInstance();
      final savedId = _prefs?.getString(themePrefKey);
      _currentTheme = AppThemeMode.fromId(savedId);
    } catch (e) {
      // In case of any disk I/O error or test environment without mock,
      // fall back safely to Espresso without crashing.
      _currentTheme = AppThemeMode.espresso;
    } finally {
      _isInitialized = true;
      notifyListeners();
    }
  }

  /// Sets the active theme mode, notifies all listening UI widgets immediately,
  /// and saves the preference to local storage asynchronously.
  Future<void> setTheme(AppThemeMode mode) async {
    if (_currentTheme == mode) return;

    _currentTheme = mode;
    notifyListeners();

    try {
      await _prefs?.setString(themePrefKey, mode.id);
    } catch (_) {
      // Persistence failure shouldn't disrupt in-memory UI
    }
  }

  /// Resets controller state for unit test isolation.
  @visibleForTesting
  void resetForTesting({
    AppThemeMode initial = AppThemeMode.espresso,
    SharedPreferences? prefs,
  }) {
    _currentTheme = initial;
    _prefs = prefs;
    _isInitialized = true;
    notifyListeners();
  }
}
