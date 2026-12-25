import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:ui';

class ScanScreen extends StatefulWidget {
  final String selectedLanguage; // Language preference passed from the previous screen
  const ScanScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> with SingleTickerProviderStateMixin {
  // Logic states for scanning process
  bool isProcessing = false;
  bool showResult = false;
  late AnimationController _animationController;

  // Mock data for AI analysis results
  String diseaseName = "Leaf Blight";
  double confidence = 92.5;
  String severity = "Moderate";

  // Variables to hold localized text strings
  late String appBarTitle, alignText, instruction1, instruction2, scanBtnText,
      analyzingText, mappingText, infectionDetected, reportTitle,
      recTitle, rescanBtn, diseaseLabel, accuracyLabel, levelLabel, actionText;

  @override
  void initState() {
    super.initState();
    // Animation controller for the moving scan line and pulsing effects
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _initializeText();
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "اے آئی نیورل اسکین";
      alignText = "ٹارگٹ کو فریم کے اندر رکھیں";
      instruction1 = "بہترین نتائج کے لیے 80% روانی یقینی بنائیں";
      instruction2 = "نیورل انجن کو فوکس کر رہا ہے...";
      scanBtnText = "اسکین شروع کریں";
      analyzingText = "ڈیٹا کا تجزیہ ہو رہا ہے";
      mappingText = "کلاؤڈ ڈیٹا بیس کے ساتھ نمونوں کی مماثلت";
      infectionDetected = "انفیکشن کی تشخیص ہوئی";
      reportTitle = "تشخیصی رپورٹ";
      recTitle = "ماہرانہ تجویز";
      rescanBtn = "دوبارہ اسکین کریں";
      diseaseLabel = "بیماری";
      accuracyLabel = "درستگی";
      levelLabel = "سطح";
      actionText = "نامیاتی نیم کے تیل کا سپرے کریں اور ہوا کی آمد و رفت کے لیے پودوں کے درمیان مناسب فاصلہ رکھیں۔";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "AI NEURAL SCAN";
      alignText = "TARGET KO FRAME MEIN RAKHEIN";
      instruction1 = "Behtar results ke liye 80% visibility lazmi hai";
      instruction2 = "Neural Engine focus ho raha hai...";
      scanBtnText = "SCAN SHURU KAREIN";
      analyzingText = "DATA ANALYZE HO RAHA HAI";
      mappingText = "Cloud database se patterns match ho rahe hain";
      infectionDetected = "Infection Detected";
      reportTitle = "DIAGNOSIS REPORT";
      recTitle = "EXPERT RECOMMENDATION";
      rescanBtn = "DOBARA SCAN KAREIN";
      diseaseLabel = "Bimari";
      accuracyLabel = "Accuracy";
      levelLabel = "Level";
      actionText = "Organic Neem oil ka spray karein aur plants ke darmiyan munasib fasla rakhein.";
    } else {
      // English Default
      appBarTitle = "AI NEURAL SCAN";
      alignText = "ALIGN TARGET WITHIN FRAME";
      instruction1 = "Ensure 80% visibility for best results";
      instruction2 = "Focusing Neural Engine...";
      scanBtnText = "INITIATE SCAN";
      analyzingText = "ANALYZING DATA";
      mappingText = "Mapping patterns with Cloud Database";
      infectionDetected = "Infection Detected";
      reportTitle = "DIAGNOSIS REPORT";
      recTitle = "EXPERT RECOMMENDATION";
      rescanBtn = "RE-SCAN SPECIMEN";
      diseaseLabel = "Disease";
      accuracyLabel = "Accuracy";
      levelLabel = "Level";
      actionText = "Spray organic Neem oil and ensure proper plant spacing to improve airflow.";
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      body: Stack(
        children: [
          // DECORATIVE BACKGROUND: Subtle glow in the top-right corner
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFC5FF4A).withValues(alpha: 0.05)
              ),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 70, sigmaY: 70), child: Container()),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildModernAppBar(context),
                // Switch between Entry, Processing, and Result views based on state
                Expanded(child: _buildCurrentState()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: APP BAR
  // Custom minimal header with back navigation and centered title
  Widget _buildModernAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              appBarTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 3),
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  // LOGIC: State Management for the scan lifecycle
  Widget _buildCurrentState() {
    if (isProcessing) return _buildModernProcessingScreen();
    if (showResult) return _buildModernResultScreen();
    return _buildModernEntryScreen();
  }

  // VIEW 1: ENTRY SCREEN (Camera UI View)
  // Shows the target frame and the scanning animation line
  Widget _buildModernEntryScreen() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Text(alignText, style: const TextStyle(color: Colors.white38, fontSize: 11, letterSpacing: 1.5)),
            const SizedBox(height: 30),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height * 0.40,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: Image.asset(
                      'assets/img.png',
                      fit: BoxFit.cover,
                      opacity: const AlwaysStoppedAnimation(.4),
                    ),
                  ),
                ),
                // Corner Brackets for the camera frame
                Positioned(top: 25, left: 25, child: _buildNeonBracket(0)),
                Positioned(top: 25, right: 25, child: _buildNeonBracket(1)),
                Positioned(bottom: 25, left: 25, child: _buildNeonBracket(2)),
                Positioned(bottom: 25, right: 25, child: _buildNeonBracket(3)),

                // SCANNING LINE ANIMATION: Moves up and down the frame
                AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return Positioned(
                      top: 40 + (_animationController.value * (MediaQuery.of(context).size.height * 0.30)),
                      left: 40, right: 40,
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          color: const Color(0xFFC5FF4A),
                          boxShadow: [
                            BoxShadow(
                                color: const Color(0xFFC5FF4A).withValues(alpha: 0.5),
                                blurRadius: 10,
                                spreadRadius: 2
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),
            _buildModernInstruction(Icons.light_mode_outlined, instruction1),
            _buildModernInstruction(Icons.shutter_speed_rounded, instruction2),
            const SizedBox(height: 40),

            // MAIN SCAN TRIGGER BUTTON: Initiates the AI process
            GestureDetector(
              onTap: () => _startScanning(),
              child: Container(
                height: 80, width: 80,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFC5FF4A).withValues(alpha: 0.2), width: 2),
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFC5FF4A),
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Color(0xFFC5FF4A), blurRadius: 20, spreadRadius: -5)],
                  ),
                  child: const Icon(Icons.center_focus_strong, color: Colors.black, size: 30),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(scanBtnText, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 3, fontSize: 10, color: Color(0xFFC5FF4A))),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // VIEW 2: PROCESSING SCREEN (Loading State)
  // Shows a biotech icon with pulsing neural rings
  Widget _buildModernProcessingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 180, width: 180,
                child: CircularProgressIndicator(
                  strokeWidth: 1,
                  color: const Color(0xFFC5FF4A).withValues(alpha: 0.3),
                ),
              ),
              const Icon(Icons.biotech_rounded, size: 50, color: Color(0xFFC5FF4A)),

              // Pulsing neural rings animation
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return Container(
                    width: 130 + (_animationController.value * 40),
                    height: 130 + (_animationController.value * 40),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFFC5FF4A).withValues(alpha: 1 - _animationController.value),
                          width: 1
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 40),
          Text(analyzingText, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 5, color: Colors.white)),
          const SizedBox(height: 10),
          Text(mappingText, style: const TextStyle(color: Colors.white38, fontSize: 11)),
        ],
      ),
    );
  }

  // VIEW 3: RESULT SCREEN (Diagnosis View)
  // Shows the scanned leaf image and the AI analysis report
  Widget _buildModernResultScreen() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Container(
              height: 220,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/img.png'), fit: BoxFit.cover),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Colors.black.withValues(alpha: 0.8), Colors.transparent],
                  ),
                ),
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomLeft,
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 20),
                    const SizedBox(width: 10),
                    Text(infectionDetected, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),
          Text(reportTitle, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFC5FF4A), letterSpacing: 2)),
          const SizedBox(height: 12),
          _buildModernReportCard(), // Card showing disease, accuracy, and severity
          const SizedBox(height: 25),
          Text(recTitle, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFC5FF4A), letterSpacing: 2)),
          const SizedBox(height: 12),
          _buildModernActionCard(), // AI Expert Recommendation strip
          const SizedBox(height: 30),
          _buildPrimaryButton(rescanBtn, () => setState(() => showResult = false)),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // HELPER: Builds stylized corner brackets for the scan frame
  Widget _buildNeonBracket(int pos) {
    return Container(
      height: 40, width: 40,
      decoration: BoxDecoration(
        border: Border(
          top: pos < 2 ? const BorderSide(color: Color(0xFFC5FF4A), width: 3) : BorderSide.none,
          bottom: pos >= 2 ? const BorderSide(color: Color(0xFFC5FF4A), width: 3) : BorderSide.none,
          left: pos % 2 == 0 ? const BorderSide(color: Color(0xFFC5FF4A), width: 3) : BorderSide.none,
          right: pos % 2 != 0 ? const BorderSide(color: Color(0xFFC5FF4A), width: 3) : BorderSide.none,
        ),
      ),
    );
  }

  // HELPER: Bullet point style instructions
  Widget _buildModernInstruction(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFC5FF4A).withValues(alpha: 0.5), size: 16),
          const SizedBox(width: 15),
          Text(text, style: const TextStyle(color: Colors.white60, fontSize: 12)),
        ],
      ),
    );
  }

  // HELPER: Detailed report card builder with localization logic
  Widget _buildModernReportCard() {
    String displayDisease = diseaseName;
    String displaySeverity = severity;
    if(widget.selectedLanguage == 'Urdu') {
      if(diseaseName == "Leaf Blight") displayDisease = "لیف بلائٹ (پتوں کا جھلساؤ)";
      if(severity == "Moderate") displaySeverity = "درمیانہ";
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          _reportRow(diseaseLabel, displayDisease, Colors.redAccent),
          const Divider(height: 30, color: Colors.white10),
          _reportRow(accuracyLabel, "${confidence}%", Colors.white),
          const Divider(height: 30, color: Colors.white10),
          _reportRow(levelLabel, displaySeverity, Colors.orangeAccent),
        ],
      ),
    );
  }

  // HELPER: Single row inside the report card
  Widget _reportRow(String label, String val, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontWeight: FontWeight.bold, fontSize: 11)),
        Text(val, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 16)),
      ],
    );
  }

  // HELPER: Expert recommendation action card
  Widget _buildModernActionCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFC5FF4A).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFC5FF4A).withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_user_rounded, color: Color(0xFFC5FF4A), size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              actionText,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 13, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  // HELPER: Stylish primary action button (Re-scan)
  Widget _buildPrimaryButton(String label, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFC5FF4A),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          elevation: 5,
          shadowColor: const Color(0xFFC5FF4A).withValues(alpha: 0.3),
        ),
        child: Text(label, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 1.5, fontSize: 14)),
      ),
    );
  }

  // FUNCTION: Simulates AI processing time
  void _startScanning() {
    setState(() => isProcessing = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() { isProcessing = false; showResult = true; });
      }
    });
  }
}