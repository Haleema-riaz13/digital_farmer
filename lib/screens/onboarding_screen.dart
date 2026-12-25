import 'package:flutter/material.dart';
import 'language_selection_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    // INITIALIZATION: Setting up an animation controller for the pulsing glow effect
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    // DISPOSE: Cleaning up the controller to prevent memory leaks
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A), // Deep Forest Black theme
      body: Stack(
        children: [
          // 1. BACKGROUND LAYER:
          // Displays the cinematic farm background.
          // Using .withValues(alpha: 0.35) for the dark tint overlay.
          Positioned.fill(
            child: Image.asset(
              'assets/farm_background.png',
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.35),
              colorBlendMode: BlendMode.darken,
            ),
          ),

          // 2. GRADIENT OVERLAY:
          // Adds a smooth transition from transparent to solid black at the bottom.
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.8),
                    Colors.black,
                  ],
                ),
              ),
            ),
          ),

          // 3. UI CONTENT LAYER:
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  const SizedBox(height: 60),

                  // WIDGET: Tech-Avatar with an animated glowing ring
                  _buildAnimatedAvatar(),

                  const SizedBox(height: 50),

                  // BRANDING: Modern bold title
                  const Text(
                    "DIGITAL FARMER\nAVATAR",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.5,
                      height: 1,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // DESCRIPTION: App's value proposition
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "Your personal AI assistant for smarter crop management and instant diagnosis.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 16,
                        height: 1.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // ACTION: Navigation button to start the experience
                  _buildModernActionButton(context),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HELPER: Builds the animated circular avatar with pulsing shadow and border
  Widget _buildAnimatedAvatar() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                const Color(0xFFC5FF4A).withValues(alpha: _controller.value),
                const Color(0xFF1B5E20),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFC5FF4A).withValues(alpha: 0.15 * _controller.value),
                blurRadius: 30,
                spreadRadius: 10,
              )
            ],
          ),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
            child: ClipOval(
              child: Image.asset(
                'assets/farmer_avatar.png',
                height: 210,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.account_circle, size: 140, color: Colors.white24),
              ),
            ),
          ),
        );
      },
    );
  }

  // HELPER: Builds the high-end gradient action button (Get Started)
  Widget _buildModernActionButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigation: Moves to the Language Selection Screen
        Navigator.push(context, MaterialPageRoute(builder: (context) => const LanguageSelectionScreen()));
      },
      child: Container(
        width: double.infinity,
        height: 65,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFC5FF4A).withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            )
          ],
          gradient: const LinearGradient(
            colors: [Color(0xFFC5FF4A), Color(0xFF8EB233)],
          ),
        ),
        child: const Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "GET STARTED",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(width: 12),
              Icon(Icons.arrow_forward_ios_rounded, color: Colors.black, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}