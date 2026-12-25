import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_screen.dart'; // Ensure correct path

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  double _progressValue = 0.0;

  @override
  void initState() {
    super.initState();
    _startLoading(); // Starts the progress animation logic on screen initialization
  }

  // LOGIC: Timer-based progress increment to simulate loading
  void _startLoading() {
    Timer.periodic(const Duration(milliseconds: 35), (timer) {
      if (!mounted) return;
      setState(() {
        if (_progressValue < 1.0) {
          _progressValue += 0.01;
        } else {
          timer.cancel(); // Stop the timer when progress reaches 100%
          _navigateToOnboarding(); // Move to the next screen
        }
      });
    });
  }

  // NAVIGATION: Replaces the current screen with the OnboardingScreen
  void _navigateToOnboarding() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND IMAGE: Fills the entire screen
          Positioned.fill(
            child: Image.asset(
              'assets/img.png',
              fit: BoxFit.cover,
            ),
          ),

          // 2. DARK OVERLAY GRADIENT:
          // Created using .withValues(alpha: ...) for modern Flutter compatibility.
          // Provides a professional dark look to ensure text readability.
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.85),
                    Colors.black.withValues(alpha: 0.60),
                    Colors.black.withValues(alpha: 0.95),
                  ],
                ),
              ),
            ),
          ),

          // 3. MAIN UI CONTENT: Organized with a SafeArea to avoid notches
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start, // Left Align Everything
                children: [

                  // TOP SECTION: Brand Identity and Slogan
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Decorative accent line
                      Container(
                        height: 4,
                        width: 40,
                        color: Colors.greenAccent.shade400,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "THE\nDIGITAL\nFARMER",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 52, // Large & Impactful typography
                          fontWeight: FontWeight.w900, // Super Bold weight
                          height: 1.1, // Tight line spacing
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "THE SMART WAY TO GROW",
                        style: TextStyle(
                          color: Colors.greenAccent.shade400,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),

                  // BOTTOM SECTION: Progress metrics and the Chunky Loading Bar
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "BOOTING ENGINE...",
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                          Text(
                            "${(_progressValue * 100).toInt()}%",
                            style: TextStyle(
                              color: Colors.greenAccent.shade400,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      // WIDGET: Custom Chunky Loading Bar with Gradient fill
                      Container(
                        height: 14,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: _progressValue,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.greenAccent.shade700,
                                  Colors.greenAccent.shade400,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}