import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ✅ TEMP PROVIDER FOR USER STATE (LATER CONNECT TO API)
final isGuestProvider = StateProvider<bool>((ref) => true);

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final isGuest = ref.watch(isGuestProvider);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.onBackground,
        title: const Text("Profile"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ✅ PROFILE CARD
          //_profileCard(context, colors, true),
          _profileCard(context, colors, isGuest),

          const SizedBox(height: 24),

          // ✅ MUSIC USER OPTIONS
          _menuTile(Icons.queue_music_rounded, "My Playlist"),
          _menuTile(Icons.favorite_rounded, "Favourite"),
          _menuTile(Icons.history_rounded, "Recently Played"),
          _menuTile(Icons.download_rounded, "Downloads"),
          _menuTile(Icons.lightbulb_outline_rounded, "Suggest a Song"),

          const SizedBox(height: 24),

          // ✅ ACCOUNT ACTIONS
          _menuTile(Icons.logout_rounded, "Logout", isDanger: true),
          _menuTile(Icons.delete_forever_rounded, "Delete My Account",
              isDanger: true),
        ],
      ),
    );
  }

  // ✅ PREMIUM PROFILE CARD
  Widget _profileCard(
      BuildContext context, ColorScheme colors, bool isGuest) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          // ✅ PROFILE IMAGE
          CircleAvatar(
            radius: 32,
            backgroundColor: colors.primary.withOpacity(0.2),
            child: Icon(
              Icons.person_rounded,
              color: colors.primary,
              size: 32,
            ),
          ),

          const SizedBox(width: 16),

          // ✅ USER INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isGuest ? "Guest User" : "Rahul Sharma",
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isGuest ? "Login to unlock all features" : "rahul@gmail.com",
                  style: TextStyle(
                    color: colors.onSurface.withOpacity(0.6),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // ✅ EDIT BUTTON (ONLY FOR LOGGED USER)
          if (!isGuest)
            IconButton(
              onPressed: () {
                print("Edit Profile");
              },
              icon: Icon(Icons.edit_rounded, color: colors.primary),
            ),
        ],
      ),
    );
  }

  // ✅ REUSABLE MENU TILE
  Widget _menuTile(IconData icon, String title,
      {bool isDanger = false}) {
    return ListTile(
      leading: Icon(icon, color: isDanger ? Colors.red : null),
      title: Text(
        title,
        style: TextStyle(
          color: isDanger ? Colors.red : null,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      onTap: () {
        print("$title tapped");
      },
    );
  }
}
