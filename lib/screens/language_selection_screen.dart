import 'package:flutter/material.dart';
import 'welcome_screen.dart'; // Ensure this matches your file name
import 'dart:async';
import 'dart:ui';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> with SingleTickerProviderStateMixin {
  // Logic states for loading animation
  bool _isLoading = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    // PULSE ANIMATION: Creates the breathing effect for the logo and background glow
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    // DISPOSE: Cleaning up controller to prevent memory leaks
    _pulseController.dispose();
    super.dispose();
  }

  // FUNCTION: Handles the language choice and simulates a 2-second setup delay
  void _handleLanguageSelection(BuildContext context, String lang) {
    setState(() => _isLoading = true);

    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isLoading = false);
        // NAVIGATION: Passes the chosen language value to the WelcomeScreen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WelcomeScreen(selectedLanguage: lang),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // BACKGROUND IMAGE: Full screen asset with a fixed opacity animation
          Positioned.fill(
            child: Image.asset(
              'assets/img1.png',
              fit: BoxFit.cover,
              opacity: const AlwaysStoppedAnimation(0.6),
            ),
          ),

          // BACKGROUND GLOW: A soft pulsing neon circle in the corner
          // .withValues(alpha: ...) is used for modern precision
          Positioned(
            top: -150,
            left: -50,
            child: FadeTransition(
              opacity: _pulseController,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFC5FF4A).withValues(alpha: 0.15),
                ),
                child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), child: Container()),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      _buildAnimatedLogo(), // Central pulsing icon
                      const SizedBox(height: 50),
                      const Text(
                        "SELECT LANGUAGE",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Stylized Gradient Divider
                      Container(
                        height: 2,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: const LinearGradient(colors: [Color(0xFFC5FF4A), Colors.transparent]),
                        ),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Zubaan ka intekhab karein",
                        style: TextStyle(color: Colors.white60, fontSize: 16, fontWeight: FontWeight.w300),
                      ),
                      const SizedBox(height: 60),

                      // VIEW SWITCHER: Toggles between the loader and the language cards
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 600),
                        switchInCurve: Curves.easeOutBack,
                        child: _isLoading
                            ? _buildModernGlassLoader()
                            : _buildLanguageOptions(),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: Animated Logo with shadow pulsing based on the controller
  Widget _buildAnimatedLogo() {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFC5FF4A).withValues(alpha: 0.3 * _pulseController.value), width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFC5FF4A).withValues(alpha: 0.2 * _pulseController.value),
                blurRadius: 40,
                spreadRadius: 10,
              )
            ],
          ),
          child: const Icon(Icons.eco_rounded, size: 70, color: Color(0xFFC5FF4A)),
        );
      },
    );
  }

  // WIDGET: A glassmorphism loader shown during language processing
  Widget _buildModernGlassLoader() {
    return Column(
      key: const ValueKey(1),
      children: [
        const SizedBox(
          height: 70,
          width: 70,
          child: CircularProgressIndicator(
            color: Color(0xFFC5FF4A),
            strokeWidth: 3,
          ),
        ),
        const SizedBox(height: 30),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white10),
              ),
              child: const Text(
                "Personalizing Experience...",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // WIDGET: Container for English, Urdu, and Roman Urdu options
  Widget _buildLanguageOptions() {
    return Column(
      key: const ValueKey(2),
      children: [
        _buildModernLanguageCard("English", "Select your language", "EN", "English"),
        const SizedBox(height: 20),
        _buildModernLanguageCard("اردو", "اپنی زبان منتخب کریں", "UR", "Urdu"),
        const SizedBox(height: 20),
        _buildModernLanguageCard("Roman Urdu", "Apni zuban muntakhib karein", "RU", "Roman Urdu"),
      ],
    );
  }

  // HELPER: Builds the interactive glass-style language selection card
  Widget _buildModernLanguageCard(String title, String sub, String code, String languageValue) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(
          colors: [Colors.white.withValues(alpha: 0.15), Colors.white.withValues(alpha: 0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _handleLanguageSelection(context, languageValue),
              splashColor: const Color(0xFFC5FF4A).withValues(alpha: 0.2),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Row(
                  children: [
                    // Code Indicator (e.g., EN, UR)
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFFC5FF4A).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: const Color(0xFFC5FF4A).withValues(alpha: 0.3)),
                      ),
                      child: Center(
                        child: Text(code, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, fontSize: 18)),
                      ),
                    ),
                    const SizedBox(width: 20),
                    // Language Labels
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white)),
                          const SizedBox(height: 4),
                          Text(sub, style: const TextStyle(fontSize: 12, color: Colors.white38)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: Color(0xFFC5FF4A)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}