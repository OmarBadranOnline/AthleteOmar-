import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/repositories/settings_repository.dart';
import 'app_theme.dart';

// Provides the current active ThemeData
final themeProvider = NotifierProvider<ThemeNotifier, ThemeData>(() {
  return ThemeNotifier();
});

class ThemeNotifier extends Notifier<ThemeData> {
  late SettingsRepository _settingsRepo;

  @override
  ThemeData build() {
    _settingsRepo = ref.watch(settingsRepositoryProvider);
    _loadTheme();
    return AppTheme.relaxationTheme;
  }

  Future<void> _loadTheme() async {
    final settings = await _settingsRepo.getSettings();
    if (settings != null) {
      state = settings.themeVibe == 'action'
          ? AppTheme.actionTheme
          : AppTheme.relaxationTheme;
    }
  }

  Future<void> toggleTheme(String vibe) async {
    await _settingsRepo.updateThemeVibe(vibe);
    state = vibe == 'action' ? AppTheme.actionTheme : AppTheme.relaxationTheme;
  }
}
