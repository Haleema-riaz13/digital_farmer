import 'package:flutter/material.dart';
import 'dart:ui';

class PrivacyPolicyScreen extends StatefulWidget {
  final String selectedLanguage;

  const PrivacyPolicyScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  // Variables to hold localized text for titles and headers
  late String appBarTitle, introduction, dataCollectHeader, dataUseHeader, dataShareHeader, contactHeader, lastUpdated;

  @override
  void initState() {
    super.initState();
    _initializeLanguage(); // Initialize text based on language on startup
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English strings
  void _initializeLanguage() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "پرائیویسی پالیسی";
      introduction = "ڈیجیٹل فارمر آپ کے ڈیٹا کی حفاظت کے لیے پرعزم ہے۔";
      dataCollectHeader = "1. معلومات جو ہم جمع کرتے ہیں";
      dataUseHeader = "2. ہم آپ کی معلومات کیسے استعمال کرتے ہیں";
      dataShareHeader = "3. معلومات کا اشتراک";
      contactHeader = "4. ہم سے رابطہ کریں";
      lastUpdated = "آخری تازہ کاری: 10 اکتوبر 2023";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "Privacy Policy";
      introduction = "Digital Farmer aapke data ki hifazat ke liye committed hai.";
      dataCollectHeader = "1. Maaloomat jo hum collect karte hain";
      dataUseHeader = "2. Hum aapki maaloomat kaise istemaal karte hain";
      dataShareHeader = "3. Information share karna";
      contactHeader = "4. Hum se rabta karein";
      lastUpdated = "Aakhri update: 10 October 2023";
    } else {
      // Default English localization
      appBarTitle = "Privacy Policy";
      introduction = "Digital Farmer is committed to protecting your privacy and data.";
      dataCollectHeader = "1. Information We Collect";
      dataUseHeader = "2. How We Use Your Information";
      dataShareHeader = "3. Information Sharing";
      contactHeader = "4. Contact Us";
      lastUpdated = "Last Updated: October 10, 2023";
    }
  }

  // Standard policy summary text used within the app logic
  final String _samplePolicyText = """
At Digital Farmer, we understand that your agricultural data is sensitive. This policy outlines how we handle your personal and farm-related information.

1. Information We Collect:
• Personal Data: Name, Phone Number, CNIC (if linked).
• Farm Data: Farm location (GPS), soil test results, crop types, and history.
• Device Data: Device ID, operating system, and app usage logs.

2. How We Use Your Information:
• To provide personalized AI crop insights and irrigation schedules.
• To connect you with relevant experts and buyers.
• To improve the app's performance and accuracy.

3. Information Sharing:
We do not sell your data. We may share anonymous, aggregated data for research purposes. Personal data is shared only with your explicit consent (e.g., when contacting an expert).

4. Data Security:
We use professional encryption standards to protect your data from unauthorized access.

By using Digital Farmer, you agree to this Privacy Policy.
  """;

  @override
  Widget build(BuildContext context) {
    // Theme colors for consistent branding
    const Color cardColor = Color(0xFF161D16);
    const Color accentColor = Color(0xFFC5FF4A);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true, // Content flows behind the transparent AppBar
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
          // BACKGROUND DECORATION: Soft green glow circle for visual depth
          Positioned(
            top: 100,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF1B5E20).withValues(alpha: 0.15)
              ),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90), child: Container()),
            ),
          ),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 120, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // MAIN CARD: Glass-morphism container for the policy content
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(30),
                    // Border transparency updated to .withValues
                    border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Timestamp of the latest policy update
                      Text(
                        lastUpdated,
                        style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                      const SizedBox(height: 20),

                      // Welcome/Introductory text
                      Text(
                        introduction,
                        style: TextStyle(color: accentColor.withValues(alpha: 0.8), fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 15),
                      const Divider(color: Colors.white10),
                      const SizedBox(height: 15),

                      // DYNAMIC SECTIONS: Building each part of the policy
                      _buildPolicySection(dataCollectHeader),
                      _buildPolicySection(dataUseHeader),
                      _buildPolicySection(dataShareHeader),

                      // CONTACT BLOCK: Highlighted area for privacy inquiries
                      _buildPolicySection(contactHeader),
                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.03),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.email_outlined, color: Colors.orangeAccent, size: 20),
                            SizedBox(width: 15),
                            Text("privacy@digitalfarmer.pk", style: TextStyle(color: Colors.white70, fontSize: 14)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HELPER WIDGET: Reusable section builder for policy points
  Widget _buildPolicySection(String header) {
    String bodyText = "";
    // Logic to assign specific body text to the corresponding header index
    if (header.contains("1.")) bodyText = "We collect personal, farm (GPS/Soil), and device data to enhance your AI insights.";
    if (header.contains("2.")) bodyText = "We use data for AI Schedules, expert connecting, and app improving.";
    if (header.contains("3.")) bodyText = "We don't sell data. Aggregate anonymous data might be shared for research.";
    if (header.contains("4.")) bodyText = "If you have any questions or data deletion requests, contact our Privacy Officer at:";

    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            header,
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 0.5),
          ),
          const SizedBox(height: 10),
          Text(
            bodyText,
            style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }
}