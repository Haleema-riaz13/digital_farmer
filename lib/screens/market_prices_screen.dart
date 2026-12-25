import 'package:flutter/material.dart';
import 'dart:ui';

class MarketPricesScreen extends StatefulWidget {
  final String selectedLanguage;

  const MarketPricesScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<MarketPricesScreen> createState() => _MarketPricesScreenState();
}

class _MarketPricesScreenState extends State<MarketPricesScreen> {
  // Variables to hold localized text for the market UI
  late String appBarTitle, searchHint, aiStatus, lastUpdated, weightUnit;

  @override
  void initState() {
    super.initState();
    _initializeLanguage(); // Initialize text based on language selection on startup
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English strings
  void _initializeLanguage() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "آج کی مارکیٹ قیمتیں";
      searchHint = "فصل تلاش کریں...";
      aiStatus = "AI مارکیٹ کا تجزیہ کر رہا ہے";
      lastUpdated = "آخری اپڈیٹ: 10 منٹ پہلے";
      weightUnit = "فی من";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "Market Prices";
      searchHint = "Fasal search karein...";
      aiStatus = "AI Market analysis kar raha hai";
      lastUpdated = "Last updated: 10 mins ago";
      weightUnit = "per Maund";
    } else {
      // Default English localization
      appBarTitle = "Today's Market Prices";
      searchHint = "Search crop...";
      aiStatus = "AI is analyzing live market trends";
      lastUpdated = "Last updated: 10 mins ago";
      weightUnit = "per Maund";
    }
  }

  @override
  Widget build(BuildContext context) {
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
          // BACKGROUND DECORATION: Subtle green and forest-green glows for a futuristic feel
          Positioned(
              top: 100,
              right: -50,
              child: _buildBlurCircle(const Color(0xFFC5FF4A).withValues(alpha: 0.05))
          ),
          Positioned(
              bottom: -50,
              left: -50,
              child: _buildBlurCircle(const Color(0xFF1B5E20).withValues(alpha: 0.2))
          ),

          Column(
            children: [
              const SizedBox(height: 120),

              // WIDGET: AI Live Status Banner with a small loading indicator
              _buildAIStatusBanner(),

              // WIDGET: Interactive search bar for crops
              _buildSearchBar(),

              // CONTENT: Scrollable list displaying various crop prices
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _buildPriceCard("Wheat (Gandum)", "Rs. 4,200", "+ Rs. 50", true),
                    _buildPriceCard("Cotton (Phutti)", "Rs. 8,500", "- Rs. 120", false),
                    _buildPriceCard("Rice (Basmati)", "Rs. 9,800", "0.00", null),
                    _buildPriceCard("Maize (Makai)", "Rs. 2,800", "+ Rs. 15", true),
                    _buildPriceCard("Sugarcane", "Rs. 450", "0.00", null),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // HELPER: Builds a blurred decorative background circle
  Widget _buildBlurCircle(Color color) {
    return Container(
      width: 300, height: 300,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100), child: Container()),
    );
  }

  // WIDGET: Top status bar showing that AI is actively pulling market data
  Widget _buildAIStatusBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFC5FF4A).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFC5FF4A).withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome, color: Color(0xFFC5FF4A), size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(aiStatus, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                Text(lastUpdated, style: const TextStyle(color: Colors.white38, fontSize: 10)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFFC5FF4A))),
        ],
      ),
    );
  }

  // WIDGET: Modern glass-style search bar
  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: Colors.white38),
          const SizedBox(width: 15),
          Expanded(
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(hintText: searchHint, hintStyle: const TextStyle(color: Colors.white24), border: InputBorder.none),
            ),
          ),
          Icon(Icons.tune_rounded, color: const Color(0xFFC5FF4A).withValues(alpha: 0.7)),
        ],
      ),
    );
  }

  // WIDGET: Specialized card for each crop showing price, trend, and fluctuation
  Widget _buildPriceCard(String name, String price, String change, bool? isUp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withValues(alpha: 0.03)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 5),
              Text(weightUnit, style: const TextStyle(color: Colors.white38, fontSize: 11)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.w900, fontSize: 18)),
              const SizedBox(height: 5),
              Row(
                children: [
                  // Trend icon: logic for up, down, or stable prices
                  if (isUp != null)
                    Icon(isUp ? Icons.trending_up_rounded : Icons.trending_down_rounded,
                        color: isUp ? Colors.greenAccent : Colors.redAccent, size: 14),
                  const SizedBox(width: 5),
                  Text(change, style: TextStyle(
                      color: isUp == null ? Colors.white24 : (isUp ? Colors.greenAccent : Colors.redAccent),
                      fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}