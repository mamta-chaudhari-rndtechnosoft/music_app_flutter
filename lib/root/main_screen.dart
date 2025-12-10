import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_player_app/features/settings/setting_screen.dart';

import '../features/profile/presentation/profile_screen.dart';
import '../features/latest/presentation/latest_screen.dart';
import '../features/home/presentation/home_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.background,

      // ✅ MINI PLAYER PLACEHOLDER (WILL BE LIVE LATER)
      bottomSheet: _miniPlayer(colors),

      // ✅ MAIN BODY BASED ON TAB
      body: _screens[_currentIndex],

      // ✅ PREMIUM BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
            )
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            if (index == 2) {
              _openMusicMenu(context, colors); // ✅ center button
            } else {
              setState(() => _currentIndex = index);
            }
          },
          backgroundColor: colors.surface,
          selectedItemColor: colors.primary,
          unselectedItemColor: colors.onSurface.withOpacity(0.5),
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.new_releases_rounded),
              label: "Latest",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.token_outlined),
              label: "Music",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_rounded),
              label: "Settings",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  // ✅ TEMP SCREENS (PLACEHOLDERS)
  final _screens = [
    //const Center(child: Text("Home Screen")),
    //const Center(child: Text("Latest Screen")),
    HomeScreen(),
    LatestScreen(),
    const SizedBox(),
    //const Center(child: Text("Settings Screen")),
    SettingsScreen(),
    ProfileScreen(),
    //Center(child: Text("Profile Screen")),
  ];

  // ✅ MINI PLAYER UI (STATIC FOR NOW)
  Widget _miniPlayer(ColorScheme colors) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(
            color: colors.onSurface.withOpacity(0.1),
          ),
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),

          // 🎵 Song Thumbnail
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: colors.primary.withOpacity(0.2),
            ),
            child: const Icon(Icons.music_note),
          ),

          const SizedBox(width: 12),

          // 🎧 Song Info
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Sample Song Name",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  "Artist Name",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              print("Play / Pause");
            },
            icon: const Icon(Icons.play_arrow_rounded),
          ),

          const SizedBox(width: 10),
        ],
      ),
    );
  }

  // ✅ CENTER MUSIC MENU BOTTOM SHEET
  void _openMusicMenu(BuildContext context, ColorScheme colors) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: colors.surface,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          children: [
            _menuItem(Icons.person, "Artists"),
            _menuItem(Icons.album, "Albums"),
            _menuItem(Icons.queue_music, "Playlists"),
            _menuItem(Icons.category, "Categories"),
            _menuItem(Icons.library_music, "Library"),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String label) {
    return SizedBox(
      width: 90,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            child: Icon(icon, size: 26),
          ),
          const SizedBox(height: 8),
          Text(label, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
