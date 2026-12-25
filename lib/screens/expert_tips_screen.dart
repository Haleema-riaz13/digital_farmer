import 'package:flutter/material.dart';
import 'dart:ui'; // Used for Glassmorphism and Blur effects

class ExpertTipsScreen extends StatefulWidget {
  final String selectedLanguage; // Receives the language preference from the previous screen
  const ExpertTipsScreen({super.key, this.selectedLanguage = "English"});

  @override
  State<ExpertTipsScreen> createState() => _ExpertTipsScreenState();
}

class _ExpertTipsScreenState extends State<ExpertTipsScreen> {
  String selectedCategory = "General";

  // LOGIC: Categorized Tips Data Setup
  // Returns a list of categories with localized labels based on the selected language.
  List<Map<String, dynamic>> get categories {
    if (widget.selectedLanguage == "Urdu") {
      return [
        {"name": "General", "label": "عام", "icon": Icons.lightbulb_outline_rounded},
        {"name": "Irrigation", "label": "آبپاشی", "icon": Icons.water_drop_outlined},
        {"name": "Scanning", "label": "سکیننگ", "icon": Icons.camera_enhance_outlined},
        {"name": "Disease", "label": "بیماری", "icon": Icons.bug_report_outlined},
        {"name": "Finance", "label": "مالیات", "icon": Icons.account_balance_wallet_outlined},
      ];
    } else if (widget.selectedLanguage == "Roman Urdu") {
      return [
        {"name": "General", "label": "Aam", "icon": Icons.lightbulb_outline_rounded},
        {"name": "Irrigation", "label": "Abpashi", "icon": Icons.water_drop_outlined},
        {"name": "Scanning", "label": "Scanning", "icon": Icons.camera_enhance_outlined},
        {"name": "Disease", "label": "Bimari", "icon": Icons.bug_report_outlined},
        {"name": "Finance", "label": "Maliyat", "icon": Icons.account_balance_wallet_outlined},
      ];
    }
    return [
      {"name": "General", "label": "General", "icon": Icons.lightbulb_outline_rounded},
      {"name": "Irrigation", "label": "Irrigation", "icon": Icons.water_drop_outlined},
      {"name": "Scanning", "label": "Scanning", "icon": Icons.camera_enhance_outlined},
      {"name": "Disease", "label": "Disease", "icon": Icons.bug_report_outlined},
      {"name": "Finance", "label": "Finance", "icon": Icons.account_balance_wallet_outlined},
    ];
  }

  // DATA: Mapping of tip categories to their specific localized content
  Map<String, List<Map<String, String>>> get tipsData {
    if (widget.selectedLanguage == "Urdu") {
      return {
        "General": [
          {"title": "باقاعدہ نگرانی", "desc": "رنگ یا ساخت میں کسی بھی تبدیلی کے لیے اپنی فصلوں کی باقاعدگی سے نگرانی کریں۔"},
          {"title": "متوازن کھاد", "desc": "مٹی کی زرخیزی برقرار رکھنے کے لیے کھاد متوازن مقدار میں استعمال کریں۔"},
        ],
        "Irrigation": [
          {"title": "مناسب وقت", "desc": "پانی کے ضیاع کو کم کرنے کے لیے صبح سویرے یا شام گئے پانی دیں۔"},
          {"title": "نمی کی جانچ", "desc": "اگلی آبپاشی سے پہلے ہمیشہ مٹی کی نمی چیک کریں۔"},
        ],
        "Scanning": [
          {"title": "قدرتی روشنی", "desc": "بہترین نتائج کے لیے تصویر سورج کی روشنی میں بنائیں۔"},
          {"title": "صاف تصویر", "desc": "متاثرہ حصے کی قریب سے اور صاف تصویر لیں۔"},
        ],
        "Disease": [
          {"title": "فوری کارروائی", "desc": "بیماری پھیلنے سے روکنے کے لیے متاثرہ پتوں کو فوری ہٹا دیں۔"},
          {"title": "اوزاروں کی صفائی", "desc": "بیماریوں سے بچنے کے لیے اپنے اوزار ہمیشہ صاف رکھیں۔"},
        ],
        "Finance": [
          {"title": "حساب کتاب", "desc": "اپنی حقیقی ترقی دیکھنے کے لیے تمام اخراجات اور آمدنی درج کریں۔"},
          {"title": "سمجھدار خرچ", "desc": "کٹائی کے دوران غیر ضروری اخراجات سے بچنے کے لیے منصوبہ بندی کریں۔"},
        ],
      };
    } else if (widget.selectedLanguage == "Roman Urdu") {
      return {
        "General": [
          {"title": "Regular Nigrani", "desc": "Rang ya banawat mein tabdeeli ke liye faslon ki nigrani karein."},
          {"title": "Mutawazin Khaad", "desc": "Zameen ki zarkhaizi ke liye khaad ka sahi istemal karein."},
        ],
        "Irrigation": [
          {"title": "Sahi Waqt", "desc": "Pani ke zaya ko kam karne ke liye subah ya sham ko pani dein."},
          {"title": "Nami Check Karein", "desc": "Agli abpashi se pehle mitti ki nami zaroor check karein."},
        ],
        "Scanning": [
          {"title": "Natural Roshni", "desc": "Behtareen AI results ke liye dhoop mein tasveer banayein."},
          {"title": "Clear View", "desc": "Mutasira hisse ki kareeb se aur saaf tasveer lein."},
        ],
        "Disease": [
          {"title": "Fauri Amal", "desc": "Bimari phailne se rokne ke liye mutasira patton ko hata dein."},
          {"title": "Safaai", "desc": "Bimariyon se bachne ke liye apne auzaar saaf rakhein."},
        ],
        "Finance": [
          {"title": "Hisaab Kitaab", "desc": "Apne kharch aur aamdani ka record baqayda rakhein."},
          {"title": "Smart Kharch", "desc": "Unnecessary kharchon se bachne ke liye pehle se plan karein."},
        ],
      };
    }
    // Default English Data Content
    return {
      "General": [
        {"title": "Regular Monitoring", "desc": "Monitor your crops regularly for any changes in color or texture."},
        {"title": "Balanced Fertilizer", "desc": "Use fertilizers in balanced quantities to avoid soil degradation."},
      ],
      "Irrigation": [
        {"title": "Optimal Timing", "desc": "Water your crops early in the morning or late in the evening to reduce evaporation."},
        {"title": "Check Soil Moisture", "desc": "Always check soil moisture levels before starting the next irrigation cycle."},
      ],
      "Scanning": [
        {"title": "Natural Lighting", "desc": "Capture the image in natural sunlight for the most accurate AI analysis."},
        {"title": "Close-up View", "desc": "Take a clear close-up of the affected area only to help the AI focus."},
      ],
      "Disease": [
        {"title": "Immediate Action", "desc": "Remove and safely dispose of infected leaves immediately to stop the spread."},
        {"title": "Clean Tools", "desc": "Keep your farming tools clean to prevent cross-contamination between plants."},
      ],
      "Finance": [
        {"title": "Record Keeping", "desc": "Record all expenses and income regularly to see your actual growth."},
        {"title": "Smart Spending", "desc": "Plan your spending in advance to avoid unnecessary costs during harvest."},
      ],
    };
  }

  @override
  Widget build(BuildContext context) {
    // Dynamic localization for the AppBar and section tags
    String appBarTitle = "EXPERT GUIDANCE";
    String insightSuffix = "Insights";

    if (widget.selectedLanguage == "Urdu") {
      appBarTitle = "ماہرانہ رہنمائی";
      insightSuffix = "معلومات";
    } else if (widget.selectedLanguage == "Roman Urdu") {
      appBarTitle = "EXPERT GUIDANCE";
      insightSuffix = "Insights";
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(appBarTitle, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 2)),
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
          // BACKGROUND DECORATION: Soft lime-green glow in the corner
          Positioned(
            top: 50,
            right: -50,
            child: _buildBlurCircle(const Color(0xFFC5FF4A).withValues(alpha: 0.05)),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _buildModernCategoryHeader(), // Horizontal category selection bar
                const SizedBox(height: 10),
                // Section Subheader showing selected category name
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                  child: Text(
                    "${categories.firstWhere((c) => c['name'] == selectedCategory)['label']} $insightSuffix".toUpperCase(),
                    style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 11),
                  ),
                ),
                Expanded(
                  child: _buildModernTipsList(), // Vertical list of localized tips
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // HELPER: Builds a blurred decorative background circle
  Widget _buildBlurCircle(Color color) {
    return Container(
      width: 250, height: 250,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), child: Container()),
    );
  }

  // WIDGET: Horizontal scroll bar for switching between tip categories
  Widget _buildModernCategoryHeader() {
    final currentCategories = categories;
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: currentCategories.length,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          bool isActive = selectedCategory == currentCategories[index]['name'];
          return GestureDetector(
            onTap: () => setState(() => selectedCategory = currentCategories[index]['name']),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 90,
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFFC5FF4A) : const Color(0xFF161D16),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: isActive ? Colors.transparent : Colors.white.withValues(alpha: 0.05)),
                boxShadow: isActive ? [BoxShadow(color: const Color(0xFFC5FF4A).withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 5))] : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(currentCategories[index]['icon'], color: isActive ? Colors.black : Colors.white54, size: 26),
                  const SizedBox(height: 8),
                  Text(
                    currentCategories[index]['label'],
                    style: TextStyle(color: isActive ? Colors.black : Colors.white54, fontSize: 11, fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // WIDGET: Logic to generate the list of tips for the selected category
  Widget _buildModernTipsList() {
    List<Map<String, String>> currentTips = tipsData[selectedCategory] ?? [];
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      physics: const BouncingScrollPhysics(),
      itemCount: currentTips.length,
      itemBuilder: (context, index) {
        return _buildModernTipCard(currentTips[index]['title']!, currentTips[index]['desc']!, index + 1);
      },
    );
  }

  // HELPER: Specialized card component for an individual expert tip
  Widget _buildModernTipCard(String title, String desc, int step) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.03)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step Number Indicator
          Container(
            height: 40, width: 40,
            decoration: BoxDecoration(color: const Color(0xFFC5FF4A).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text("0$step", style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.w900, fontSize: 14))),
          ),
          const SizedBox(width: 20),
          // Tip Content Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5)),
                const SizedBox(height: 10),
                Text(desc, style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: 0.5), height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}