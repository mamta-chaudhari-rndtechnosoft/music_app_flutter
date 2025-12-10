import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/theme_provider.dart';

final notificationProvider = StateProvider<bool>((ref) => true);

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final notificationsEnabled = ref.watch(notificationProvider);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.onBackground,
        title: const Text("Settings"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ✅ THEME SECTION
          _sectionTitle("Appearance"),
          _settingsTile(
            icon: Icons.palette_outlined,
            title: "Theme",
            subtitle: "Light / Dark / System",
            onTap: () => _openThemeSelector(context, ref),
          ),

          const SizedBox(height: 20),

          // ✅ NOTIFICATION
          _sectionTitle("Notifications"),
          SwitchListTile(
            value: notificationsEnabled,
            onChanged: (value) =>
            ref.read(notificationProvider.notifier).state = value,
            activeColor: colors.primary,
            title: const Text("Enable Push Notification"),
          ),

          const SizedBox(height: 20),

          // ✅ GENERAL
          _sectionTitle("General"),
          _settingsTile(
            icon: Icons.star_rate_rounded,
            title: "Rate App",
            onTap: () {
              print("Open Play Store");
            },
          ),
          _settingsTile(
            icon: Icons.share_rounded,
            title: "Share App",
            onTap: () {
              print("Share app link");
            },
          ),
          _settingsTile(
            icon: Icons.apps_rounded,
            title: "More Apps",
            onTap: () {
              print("Open developer page");
            },
          ),

          const SizedBox(height: 20),

          // ✅ LEGAL
          _sectionTitle("Legal"),
          _settingsTile(
            icon: Icons.info_outline_rounded,
            title: "About Us",
            onTap: () {
              print("Open About Us");
            },
          ),
          _settingsTile(
            icon: Icons.description_outlined,
            title: "Terms of Use",
            onTap: () {
              print("Open Terms");
            },
          ),
          _settingsTile(
            icon: Icons.privacy_tip_outlined,
            title: "Privacy Policy",
            onTap: () {
              print("Open Privacy Policy");
            },
          ),
        ],
      ),
    );
  }

  // ✅ BEAUTIFUL SECTION HEADER
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 1,
        ),
      ),
    );
  }

  // ✅ REUSABLE SETTINGS TILE
  Widget _settingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      onTap: onTap,
    );
  }

  // ✅ THEME SELECTOR BOTTOM SHEET
  void _openThemeSelector(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Choose Theme",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              ListTile(
                leading: const Icon(Icons.light_mode_outlined),
                title: const Text("Light"),
                onTap: () {
                  ref.read(themeProvider.notifier).setLight();
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text("Dark"),
                onTap: () {
                  ref.read(themeProvider.notifier).setDark();
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings_suggest_outlined),
                title: const Text("System Default"),
                onTap: () {
                  ref.read(themeProvider.notifier).setSystem();
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
