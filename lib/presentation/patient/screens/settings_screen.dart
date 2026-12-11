import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/app_providers.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final authState = ref.watch(authStateProvider);
    final user = authState.user;
    final themeMode = ref.watch(themeModeProvider);
    final palette = ref.watch(paletteProvider);
    final language = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Section
          Card(
            child: ListTile(
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: colors.primaryContainer,
                backgroundImage: user?.avatarUrl != null ? NetworkImage(user!.avatarUrl!) : null,
                child: user?.avatarUrl == null
                    ? Text(
                        user?.displayName.isNotEmpty == true
                            ? user!.displayName.split(' ').map((n) => n[0]).take(2).join()
                            : 'U',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : null,
              ),
              title: Text(
                user?.displayName ?? 'User',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(user?.email ?? ''),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
          ),
          const SizedBox(height: 24),
          // Appearance
          Text('Appearance', style: theme.textTheme.labelLarge?.copyWith(color: colors.onBackground.withOpacity(0.7))),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.brightness_6, color: colors.primary),
                  title: const Text('Theme'),
                  subtitle: Text(_themeModeToString(themeMode)),
                  trailing: DropdownButton<ThemeMode>(
                    value: themeMode,
                    underline: const SizedBox(),
                    onChanged: (value) {
                      if (value != null) {
                        ref.read(themeModeProvider.notifier).setThemeMode(value);
                      }
                    },
                    items: const [
                      DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
                      DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                      DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                    ],
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.palette_outlined, color: colors.secondary),
                  title: const Text('Color Palette'),
                  subtitle: Text(palette.toUpperCase()),
                  trailing: DropdownButton<String>(
                    value: palette,
                    underline: const SizedBox(),
                    onChanged: (value) {
                      if (value != null) {
                        ref.read(paletteProvider.notifier).setPalette(value);
                      }
                    },
                    items: const [
                      DropdownMenuItem(value: 'ember', child: Text('Ember (Default)')),
                      DropdownMenuItem(value: 'ocean', child: Text('Ocean')),
                      DropdownMenuItem(value: 'forest', child: Text('Forest')),
                      DropdownMenuItem(value: 'violet', child: Text('Violet')),
                      DropdownMenuItem(value: 'graphite', child: Text('Graphite')),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Language
          Text('Language', style: theme.textTheme.labelLarge?.copyWith(color: colors.onBackground.withOpacity(0.7))),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: Icon(Icons.language, color: colors.primary),
              title: const Text('App Language'),
              subtitle: Text(AppConstants.languageNames[language] ?? language),
              trailing: DropdownButton<String>(
                value: language,
                underline: const SizedBox(),
                onChanged: (value) {
                  if (value != null) {
                    ref.read(languageProvider.notifier).setLanguage(value);
                  }
                },
                items: AppConstants.supportedLanguages.map((lang) {
                  return DropdownMenuItem(
                    value: lang,
                    child: Text(AppConstants.languageNames[lang] ?? lang),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Security
          Text('Security', style: theme.textTheme.labelLarge?.copyWith(color: colors.onBackground.withOpacity(0.7))),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.lock_outline, color: colors.primary),
                  title: const Text('Change Password'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.fingerprint, color: colors.secondary),
                  title: const Text('Biometric Login'),
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.verified_user_outlined, color: colors.primary),
                  title: const Text('Two-Factor Authentication'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Account
          Text('Account', style: theme.textTheme.labelLarge?.copyWith(color: colors.onBackground.withOpacity(0.7))),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.privacy_tip_outlined, color: colors.primary),
                  title: const Text('Privacy & Consent'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.download_outlined, color: colors.secondary),
                  title: const Text('Export My Data'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.delete_outline, color: colors.error),
                  title: const Text('Delete Account'),
                  textColor: colors.error,
                  iconColor: colors.error,
                  trailing: const Icon(Icons.chevron_right, color: Colors.red),
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // About
          Text('About', style: theme.textTheme.labelLarge?.copyWith(color: colors.onBackground.withOpacity(0.7))),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.info_outline, color: colors.primary),
                  title: const Text('About DigiHealth'),
                  subtitle: const Text('Version 1.0.0'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.article_outlined, color: colors.secondary),
                  title: const Text('Terms of Service'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.privacy_tip_outlined, color: colors.secondary),
                  title: const Text('Privacy Policy'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.logout, color: colors.error),
                  title: const Text('Sign Out'),
                  textColor: colors.error,
                  iconColor: colors.error,
                  onTap: () async {
                    await ref.read(authStateProvider.notifier).logout();
                    if (context.mounted) {
                      context.go('/auth/login');
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      default:
        return 'System';
    }
  }
}