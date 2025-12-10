import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../routes/app_routes.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, AppRoutes.main);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.background,
                  Color.lerp(colors.primary, colors.background,
                      _controller.value)!,
                ],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 🎧 GLOWING MUSIC ICON
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: colors.primary.withOpacity(0.6),
                          blurRadius: 40,
                          spreadRadius: 5,
                        ),
                      ],
                      gradient: LinearGradient(
                        colors: [
                          colors.primary,
                          colors.primary.withOpacity(0.6),
                        ],
                      ),
                    ),
                    child: Icon(
                      Icons.headphones_rounded,
                      size: 80,
                      color: colors.onPrimary,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 🎵 APP NAME
                  Text(
                    "MUSICLY",
                    style: TextStyle(
                      color: colors.onBackground,
                      fontSize: 34,
                      letterSpacing: 3,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // ✨ TAGLINE
                  Text(
                    "Feel the Music",
                    style: TextStyle(
                      color: colors.onBackground.withOpacity(0.7),
                      fontSize: 14,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ⏳ LOADING INDICATOR
                  CircularProgressIndicator(
                    color: colors.primary,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
