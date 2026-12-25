import 'package:flutter/material.dart';
import 'dart:ui';

class TermsOfServiceScreen extends StatefulWidget {
  final String selectedLanguage;

  const TermsOfServiceScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<TermsOfServiceScreen> createState() => _TermsOfServiceScreenState();
}

class _TermsOfServiceScreenState extends State<TermsOfServiceScreen> {
  // Variables to hold localized text based on the user's language selection
  late String appBarTitle, introText, section1Header, section2Header, section3Header, acceptBtn, lastUpdated;

  @override
  void initState() {
    super.initState();
    // Setting up initial strings when the widget is created
    _initializeLanguage();
  }

  // LOGIC: Localization handler to swap text between Urdu, Roman Urdu, and English
  void _initializeLanguage() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "سروس کی شرائط";
      introText = "ڈیجیٹل فارمر استعمال کرنے سے پہلے براہ کرم ان شرائط کو غور سے پڑھیں۔";
      section1Header = "1. اکاؤنٹ کا استعمال";
      section2Header = "2. اے آئی (AI) کی درستگی";
      section3Header = "3. ذمہ داری کی حد";
      acceptBtn = "میں متفق ہوں";
      lastUpdated = "آخری تازہ کاری: اپریل 2026";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "Terms of Service";
      introText = "Digital Farmer istemaal karne se pehle in sharait ko ghaur se parhein.";
      section1Header = "1. Account ka Istemal";
      section2Header = "2. AI ki Durustagi";
      section3Header = "3. Zimmedari ki Hadd";
      acceptBtn = "Main Muttafiq Hoon";
      lastUpdated = "Aakhri update: April 2026";
    } else {
      // Default English fallback
      appBarTitle = "Terms of Service";
      introText = "Please read these terms carefully before using Digital Farmer.";
      section1Header = "1. Account Usage";
      section2Header = "2. AI Accuracy";
      section3Header = "3. Limitation of Liability";
      acceptBtn = "I Accept";
      lastUpdated = "Last Updated: April 2026";
    }
  }

  @override
  Widget build(BuildContext context) {
    // Theme colors used throughout the screen
    const Color cardColor = Color(0xFF161D16);
    const Color accentColor = Color(0xFFC5FF4A);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true, // Allows the background glow to show behind the AppBar
      appBar: AppBar(
        title: Text(appBarTitle,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // BACKGROUND DECORATION:
          // A subtle green glow effect using .withValues(alpha: 0.1) instead of .withOpacity
          Positioned(
            top: 100,
            right: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF1B5E20).withValues(alpha: 0.1)
              ),
              child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container()
              ),
            ),
          ),

          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 120, 20, 40),
                  child: Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(40),
                      // Border transparency updated to .withValues
                      border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(lastUpdated, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 15),
                        // Accent text with transparency logic
                        Text(introText, style: TextStyle(color: accentColor.withValues(alpha: 0.9), fontSize: 15, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 20),
                        const Divider(color: Colors.white10),
                        const SizedBox(height: 20),

                        // CONTENT SECTIONS:
                        // Each section explains a specific legal point to the farmer
                        _buildSection(section1Header, "Users are responsible for maintaining account security and providing accurate farm data for AI analysis."),
                        _buildSection(section2Header, "AI recommendations are based on sensor data. Environmental factors may affect results. Always verify with local experts."),
                        _buildSection(section3Header, "Digital Farmer is not liable for any crop loss resulting from automated suggestions. The final decision rests with the user."),
                      ],
                    ),
                  ),
                ),
              ),

              // BOTTOM ACTION BUTTON:
              // The "Accept" button that takes the user back to the previous screen
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 10,
                      // Shadow intensity updated to .withValues
                      shadowColor: accentColor.withValues(alpha: 0.3),
                    ),
                    child: Text(acceptBtn, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // HELPER WIDGET: SECTION BUILDER
  // Reusable widget to maintain clean code for Title and Body text blocks
  Widget _buildSection(String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(body, style: const TextStyle(color: Colors.white60, fontSize: 13, height: 1.6)),
        ],
      ),
    );
  }
}