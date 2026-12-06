import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wesley_ledger_mobile/core/theme/theme_preference_controller.dart';

void main() {
  test('restores and persists the selected theme mode', () async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'dark'});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(themePreferenceControllerProvider), ThemeMode.system);
    await Future<void>.delayed(Duration.zero);
    expect(container.read(themePreferenceControllerProvider), ThemeMode.dark);

    await container
        .read(themePreferenceControllerProvider.notifier)
        .setThemeMode(ThemeMode.light);

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('theme_mode'), 'light');
    expect(container.read(themePreferenceControllerProvider), ThemeMode.light);
  });
}
