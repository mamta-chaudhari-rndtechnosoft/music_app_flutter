import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.onBackground,
        elevation: 0,
        title: const Text(
          "Home",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ✅ TOP CAROUSEL
            _homeCarousel(context, colors),

            _section("Recently Song", _horizontalSongs()),
            _section("Trending Song", _horizontalSongs()),
            _section("Popular Category", _horizontalCategory()),
            _section("Weekly Top", _horizontalSongs()),
            _section("Best Playlist", _horizontalSongs()),
            _section("Top Artist", _topArtists()),
            _section("Top Albums", _topAlbums()),
          ],
        ),
      ),
    );
  }

  // ✅ SECTION HEADER WITH VIEW ALL
  Widget _section(String title, Widget content) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 6),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    print("View All $title");
                  },
                  child: const Text("View All"),
                )
              ],
            ),
          ),
          content,
        ],
      ),
    );
  }

  // ✅ CAROUSEL WITH PLAY BUTTON
  Widget _homeCarousel(BuildContext context, ColorScheme colors) {
    return SizedBox(
      height: 190,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.9),
        itemCount: dummyBanners.length,
        itemBuilder: (context, index) {
          final banner = dummyBanners[index];

          return GestureDetector(
            onTap: () {
              print("Open carousel detail: $banner");
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: colors.primary.withOpacity(0.2),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(Icons.image,
                        size: 60, color: colors.primary),
                  ),

                  // ▶ PLAY BUTTON
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: CircleAvatar(
                      backgroundColor: colors.primary,
                      child: const Icon(Icons.play_arrow, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ✅ STANDARD HORIZONTAL SONG LIST
  Widget _horizontalSongs() {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dummySongs.length,
        itemBuilder: (_, index) {
          final song = dummySongs[index];

          return Container(
            width: 120,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child:
                  const Center(child: Icon(Icons.music_note, size: 40)),
                ),
                const SizedBox(height: 6),
                Text(
                  song,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ✅ CATEGORY LIST
  Widget _horizontalCategory() {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dummyCategory.length,
        itemBuilder: (_, index) {
          final cat = dummyCategory[index];

          return Container(
            width: 110,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(child: Text(cat)),
          );
        },
      ),
    );
  }

  // ✅ TOP ARTIST ROUND IMAGE LIST
  Widget _topArtists() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dummyArtists.length,
        itemBuilder: (_, index) {
          final artist = dummyArtists[index];

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 35,
                  child: Icon(Icons.person),
                ),
                const SizedBox(height: 6),
                Text(artist)
              ],
            ),
          );
        },
      ),
    );
  }

  // ✅ BIGGER TOP ALBUMS LIST
  Widget _topAlbums() {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dummyAlbums.length,
        itemBuilder: (_, index) {
          final album = dummyAlbums[index];

          return Container(
            width: 170,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.purple.withOpacity(0.2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.album, size: 60),
                const SizedBox(height: 10),
                Text(album),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ✅ DUMMY DATA (REPLACE WITH API LATER)
final dummyBanners = ["Banner1", "Banner2", "Banner3"];

final dummySongs = [
  "Midnight Beat",
  "Lost in Dreams",
  "Feel the Bass",
  "Ocean Vibes",
  "Neon Lights",
];

final dummyCategory = ["Pop", "Rock", "Party", "Sad", "Romantic"];

final dummyArtists = [
  "Arijit",
  "Neha",
  "Badshah",
  "Diljit",
  "Atif",
];

final dummyAlbums = [
  "Love Hits",
  "Party Non-Stop",
  "Romantic Mix",
  "Top EDM",
  "Bollywood Gold"
];
