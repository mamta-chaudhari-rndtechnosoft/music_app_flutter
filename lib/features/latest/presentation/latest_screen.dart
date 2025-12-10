import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LatestScreen extends ConsumerWidget {
  const LatestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.onBackground,
        elevation: 0,
        centerTitle: false, // ✅ Left aligned title
        title: const Text(
          "Latest",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              // ✅ Future: Open search screen or show search bar
              print("Search clicked");
            },
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyLatestSongs.length,
        itemBuilder: (context, index) {
          final song = dummyLatestSongs[index];
          return _latestSongTile(context, colors, song);
        },
      ),
    );
  }

  // ✅ PREMIUM SONG TILE
  Widget _latestSongTile(
      BuildContext context, ColorScheme colors, LatestSong song) {
    return SafeArea(
    //return Container(
      child: Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          // 🎵 BANNER / THUMBNAIL
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: colors.primary.withOpacity(0.15),
            ),
            child: Icon(
              Icons.music_note_rounded,
              color: colors.primary,
              size: 32,
            ),
          ),

          const SizedBox(width: 14),

          // 🎧 SONG INFO
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  song.artist,
                  style: TextStyle(
                    color: colors.onSurface.withOpacity(0.6),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),

                // ⭐ RATING + 👁 VIEWS
                Row(
                  children: [
                    Icon(Icons.star_rounded,
                        size: 16, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      song.rating.toString(),
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(Icons.remove_red_eye_rounded,
                        size: 16,
                        color: colors.onSurface.withOpacity(0.6)),
                    const SizedBox(width: 4),
                    Text(
                      "${song.views} views",
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ✅ PLAY BUTTON
          IconButton(
            icon: Icon(Icons.play_circle_fill_rounded,
                color: colors.primary, size: 34),
            onPressed: () {
              print("Play ${song.title}");
            },
          ),

          // ✅ 3 DOT MENU
          IconButton(
            icon: Icon(Icons.more_vert_rounded,
                color: colors.onSurface.withOpacity(0.6)),
            onPressed: () {
              _openSongMenu(context, colors, song);
            },
          ),
        ],
      ),
    )
    );
  }

  // ✅ BOTTOM SHEET MENU
  void _openSongMenu(
      BuildContext context, ColorScheme colors, LatestSong song) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: colors.surface,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _sheetTile(Icons.playlist_add_rounded, "Add to Playlist", () {
              Navigator.pop(context);
              print("Add ${song.title} to playlist");
            }),
            _sheetTile(Icons.queue_music_rounded, "Add to Queue", () {
              Navigator.pop(context);
              print("Add ${song.title} to queue");
            }),
            _sheetTile(Icons.search_rounded, "Search on YouTube", () {
              Navigator.pop(context);
              print("Search ${song.title} on YouTube");
            }),
            _sheetTile(Icons.share_rounded, "Share", () {
              Navigator.pop(context);
              print("Share ${song.title}");
            }),
          ],
        ),
      ),
    );
  }

  Widget _sheetTile(
      IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }
}

// ✅ TEMP MODEL (REPLACE WITH API MODEL LATER)
class LatestSong {
  final String title;
  final String artist;
  final double rating;
  final String views;

  LatestSong({
    required this.title,
    required this.artist,
    required this.rating,
    required this.views,
  });
}

// ✅ TEMP DATA (REMOVE WHEN API CONNECTED)
final dummyLatestSongs = [
  LatestSong(
      title: "Night Vibes",
      artist: "DJ Nova",
      rating: 4.6,
      views: "1.2M"),
  LatestSong(
      title: "Lost in Dreams",
      artist: "Arjun Verma",
      rating: 4.4,
      views: "980K"),
  LatestSong(
      title: "Feel the Beat",
      artist: "Neon X",
      rating: 4.8,
      views: "2.3M"),
  LatestSong(
      title: "Moonlight Drive",
      artist: "Ariana Sky",
      rating: 4.2,
      views: "750K"),
  LatestSong(
      title: "Bass Drop",
      artist: "Rex Storm",
      rating: 4.7,
      views: "1.9M"),
];
