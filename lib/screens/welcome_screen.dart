import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  // This variable stores the language choice passed from the previous screen
  final String selectedLanguage;

  const WelcomeScreen({super.key, this.selectedLanguage = 'English'});

  @override
  Widget build(BuildContext context) {
    // These variables will store the text strings for different languages
    String title;
    String subtitle;
    String loginText;
    String registerText;
    String footerText;

    // LOCALIZATION LOGIC:
    // This block checks the 'selectedLanguage' and assigns the correct Urdu or English text.
    if (selectedLanguage == 'Urdu') {
      title = 'کھیت میں خوش آمدید';
      subtitle = 'آپ کا ڈیجیٹل کسان دوست\nمصنوعی ذہانت سے لیس زرعی مدد';
      loginText = 'اکاؤنٹ میں لاگ ان کریں';
      registerText = 'نیا اکاؤنٹ بنائیں';
      footerText = "مصنوعی ذہانت کے ذریعے زراعت کو بااختیار بنانا";
    } else if (selectedLanguage == 'Roman Urdu') {
      title = 'Khush Amdeed';
      subtitle = 'Aap ka digital kisan dost\nAI-powered agricultural support';
      loginText = 'Login Karein';
      registerText = 'Naya Account Banayein';
      footerText = "AI ke zariye ziraat ko mazboot banana";
    } else {
      title = 'Welcome back to\nyour field';
      subtitle = 'Your digital farmer friend\nAI-powered agricultural support';
      loginText = 'Login to Account';
      registerText = 'Create New Account';
      footerText = "Empowering Agriculture through AI";
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // BACKGROUND IMAGE LAYER:
          // Displays the full-screen background image with a dark tint.
          // Note: .withValues(alpha: 0.6) is used instead of .withOpacity(0.6) for better precision.
          Positioned.fill(
            child: Image.asset(
              'assets/img.png',
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.6),
              colorBlendMode: BlendMode.darken,
              // ERROR HANDLER: Displays a gradient if image fails to load.
              errorBuilder: (context, error, stackTrace) =>
                  Container(decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF1B5E20), Colors.black], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
            ),
          ),

          // MAIN UI CONTENT LAYER:
          // SafeArea prevents content from going under the status bar or notch.
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 60),

                  // APP LOGO ICON:
                  // A leaf icon inside a circular container with modern transparency using .withValues.
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFC5FF4A).withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFC5FF4A).withValues(alpha: 0.5), width: 2),
                    ),
                    child: const Icon(Icons.eco_rounded, size: 50, color: Color(0xFFC5FF4A)),
                  ),

                  const SizedBox(height: 30),

                  // BRANDING & HEADINGS:
                  // Typography section for app name, title, and subtitle.
                  const Text(
                    'DIGITAL FARMER',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFC5FF4A),
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.5),
                  ),

                  // SPACER:
                  // Pushes the action buttons to the bottom of the screen.
                  const Spacer(),

                  // LOGIN BUTTON:
                  // Navigates to LoginScreen and passes the language preference.
                  _buildModernButton(
                      context,
                      loginText,
                      const Color(0xFFC5FF4A),
                      Colors.black,
                          () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(selectedLanguage: selectedLanguage)))
                  ),

                  const SizedBox(height: 15),

                  // REGISTER BUTTON:
                  // Navigates to RegisterScreen and passes the language preference.
                  _buildOutlineButton(
                      context,
                      registerText,
                          () => Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(selectedLanguage: selectedLanguage)))
                  ),

                  const SizedBox(height: 40),

                  // FOOTER TEXT:
                  // Minimalist footer displayed at the bottom edge.
                  Text(
                    footerText,
                    style: const TextStyle(color: Colors.white30, fontSize: 10, letterSpacing: 1),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // HELPER FUNCTION: PRIMARY FILLED BUTTON
  // Creates a solid button with shadow and rounded corners.
  Widget _buildModernButton(BuildContext context, String text, Color bgColor, Color textColor, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          elevation: 10,
          shadowColor: bgColor.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),
    );
  }

  // HELPER FUNCTION: SECONDARY OUTLINE BUTTON
  // Creates a transparent button with a subtle border.
  Widget _buildOutlineButton(BuildContext context, String text, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.white30, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: Colors.white.withValues(alpha: 0.05),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1),
        ),
      ),
    );
  }
}