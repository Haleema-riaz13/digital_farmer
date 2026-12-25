import 'package:flutter/material.dart';
import 'dart:ui'; // Used for blur and glassmorphism effects

class SensorDataScreen extends StatefulWidget {
  final String selectedLanguage; // Receives language preference from the previous screen
  const SensorDataScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<SensorDataScreen> createState() => _SensorDataScreenState();
}

class _SensorDataScreenState extends State<SensorDataScreen> {
  bool isOnline = true;
  String lastUpdated = "2 mins ago";

  // Variables to hold localized text based on the selected language
  late String appBarTitle, statusTitle, connectedMsg, lostMsg, liveLabel, offlineLabel,
      metricsTitle, trendTitle, graphText, insightText, syncText;

  @override
  void initState() {
    super.initState();
    _initializeText();
  }

  // LOGIC: Initializes all text strings based on Urdu, Roman Urdu, or English
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "لائیو سینسرز";
      statusTitle = "سسٹم کی صورتحال";
      connectedMsg = "منسلک اور فعال";
      lostMsg = "کنکشن منقطع ہو گیا";
      liveLabel = "لائیو";
      offlineLabel = "آف لائن";
      metricsTitle = "اصل وقت کی پیمائش";
      trendTitle = "رجحان کا تجزیہ";
      graphText = "تاریخی رجحانات کا ڈسپلے";
      insightText = "مٹی کی نمی تھوڑی کم ہو رہی ہے۔ آبپاشی کے شیڈول کو چیک کرنے پر غور کریں۔";
      syncText = "مطابقت پذیری";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "LIVE SENSORS";
      statusTitle = "SYSTEM STATUS";
      connectedMsg = "Connected aur Active";
      lostMsg = "Connection khatam ho gaya";
      liveLabel = "LIVE";
      offlineLabel = "OFFLINE";
      metricsTitle = "REAL-TIME METRICS";
      trendTitle = "TREND ANALYSIS";
      graphText = "Historical Trends Display";
      insightText = "Mitti ki nami kam ho rahi hai. Irrigation schedule check karein.";
      syncText = "Sync";
    } else {
      // Default English localization
      appBarTitle = "LIVE SENSORS";
      statusTitle = "SYSTEM STATUS";
      connectedMsg = "Connected & Active";
      lostMsg = "Connection Lost";
      liveLabel = "LIVE";
      offlineLabel = "OFFLINE";
      metricsTitle = "REAL-TIME METRICS";
      trendTitle = "TREND ANALYSIS";
      graphText = "Historical Trends Display";
      insightText = "Soil moisture is decreasing slightly. Consider checking irrigation schedules.";
      syncText = "Sync";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true, // Allows background decorations to show behind the AppBar
      appBar: AppBar(
        title: Text(
          appBarTitle,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 2),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          // Refresh Button: Updates the 'last updated' timestamp manually
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Color(0xFFC5FF4A)),
            onPressed: () {
              setState(() {
                lastUpdated = widget.selectedLanguage == 'Urdu' ? "ابھی" : "Just now";
              });
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // BACKGROUND DECORATION:
          // A subtle blurred green glow in the background for depth.
          Positioned(
            top: 100,
            left: -50,
            child: _buildBlurCircle(const Color(0xFF1B5E20).withValues(alpha: 0.1)),
          ),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 120, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildModernHeaderSection(), // Online status card
                const SizedBox(height: 30),
                _buildSectionTitle(metricsTitle), // "Real-time Metrics" Label
                const SizedBox(height: 15),
                _buildMetricsGrid(), // Grid containing the sensor cards
                const SizedBox(height: 30),
                _buildModernGraphSection(), // Placeholder for historical charts
                const SizedBox(height: 30),
                _buildModernInsightStrip(), // AI-powered insight message
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HELPER: Builds a blurred decorative circle for the background
  Widget _buildBlurCircle(Color color) {
    return Container(
      width: 300, height: 300,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90), child: Container()),
    );
  }

  // HELPER: Small stylized section headers
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 12),
    );
  }

  // WIDGET: SYSTEM STATUS HEADER
  // Shows if the device is currently online or offline with a "LIVE" indicator.
  Widget _buildModernHeaderSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(statusTitle, style: const TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 1)),
              const SizedBox(height: 5),
              Text(
                isOnline ? connectedMsg : lostMsg,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text("$syncText: $lastUpdated", style: const TextStyle(color: Colors.white24, fontSize: 11)),
            ],
          ),
          // Online/Offline pill indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: (isOnline ? Colors.greenAccent : Colors.redAccent).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                CircleAvatar(radius: 4, backgroundColor: isOnline ? const Color(0xFFC5FF4A) : Colors.red),
                const SizedBox(width: 8),
                Text(
                  isOnline ? liveLabel : offlineLabel,
                  style: TextStyle(color: isOnline ? const Color(0xFFC5FF4A) : Colors.red, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: SENSOR METRICS GRID
  // Organizes the 4 main sensor data points into a grid layout.
  Widget _buildMetricsGrid() {
    String m1 = "Soil Moisture", m2 = "Temperature", m3 = "Humidity", m4 = "Light Intensity";
    String s1 = "NORMAL", s2 = "OPTIMAL", s3 = "MODERATE", s4 = "HIGH";

    if (widget.selectedLanguage == 'Urdu') {
      m1 = "مٹی کی نمی"; m2 = "درجہ حرارت"; m3 = "حبس"; m4 = "روشنی کی شدت";
      s1 = "نارمل"; s2 = "بہترین"; s3 = "درمیانہ"; s4 = "زیادہ";
    }

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.1,
      children: [
        _buildModernMetricCard(m1, "45%", s1, Icons.water_drop_rounded, Colors.blueAccent),
        _buildModernMetricCard(m2, "32°C", s2, Icons.thermostat_rounded, Colors.orangeAccent),
        _buildModernMetricCard(m3, "60%", s3, Icons.cloud_rounded, Colors.tealAccent),
        _buildModernMetricCard(m4, "800 lx", s4, Icons.wb_sunny_rounded, Colors.amberAccent),
      ],
    );
  }

  // HELPER: Individual sensor card builder
  Widget _buildModernMetricCard(String title, String value, String status, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 22),
              Text(status, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
              const SizedBox(height: 2),
              Text(title, style: const TextStyle(color: Colors.white38, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  // WIDGET: TREND ANALYSIS GRAPH
  // Represents a card where historical data trends would be visualized.
  Widget _buildModernGraphSection() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(trendTitle, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1)),
              const Icon(Icons.query_stats_rounded, color: Color(0xFFC5FF4A), size: 20),
            ],
          ),
          const SizedBox(height: 25),
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.02),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.02)),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.insights_rounded, size: 40, color: Color(0xFFC5FF4A)),
                  const SizedBox(height: 12),
                  Text(graphText, style: const TextStyle(color: Colors.white24, fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: AI INSIGHT STRIP
  // A glassmorphism strip that displays AI-driven recommendations based on sensor readings.
  Widget _buildModernInsightStrip() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blueAccent.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.blueAccent.withValues(alpha: 0.1)),
          ),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome_rounded, color: Colors.blueAccent, size: 22),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  insightText,
                  style: TextStyle(color: Colors.blueAccent.withValues(alpha: 0.8), fontSize: 13, fontWeight: FontWeight.w500, height: 1.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}