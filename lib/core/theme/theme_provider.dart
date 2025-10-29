import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:rick_n_morty/core/services/storage/hive_boxes.dart';

final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system) {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final isDark = Hive.box<bool>(HiveBoxes.themeSettings).get('isDarkMode', defaultValue: false);
    if (isDark == null) {
      state = ThemeMode.system;
      return;
    }
    state = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggleTheme() async {
    final box = Hive.box<bool>(HiveBoxes.themeSettings);
    final isDark = state == ThemeMode.dark;
    state = isDark ? ThemeMode.light : ThemeMode.dark;
    await box.put('isDarkMode', !isDark);
  }
}
