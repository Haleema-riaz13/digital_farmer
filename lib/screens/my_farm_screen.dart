import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui'; // Used for Glassmorphism and Blur effects

class MyFarmScreen extends StatefulWidget {
  final String selectedLanguage; // Language preference passed from the previous screen
  const MyFarmScreen({super.key, this.selectedLanguage = "English"});

  @override
  State<MyFarmScreen> createState() => _MyFarmScreenState();
}

class _MyFarmScreenState extends State<MyFarmScreen> {
  // DATA: Initial Farm Identity Information
  Map<String, String>? farmData = {
    "name": "My Farm",
    "location": "Lahore, Punjab",
  };

  // DATA: Professional Dynamic Crop List with localized strings
  List<Map<String, String>> myCrops = [
    {
      "name": "Wheat",
      "nameUrdu": "گندم",
      "nameRoman": "Wheat",
      "area": "5 Acres",
      "areaUrdu": "5 ایکڑ",
      "sowingDate": "10 March 2026",
      "status": "Growing",
      "statusUrdu": "اگ رہی ہے",
      "statusRoman": "Growing",
    },
  ];

  // UI STRINGS: Variables to hold localized text
  late String appBarTitle, emptyMsg, regBtn, sectionCrops, sectionInsights, areaLabel, dateLabel, addCropBtn, insight1, insight2;

  @override
  void initState() {
    super.initState();
    _initializeText(); // Setting up localized strings based on language selection
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "فارم مینجمنٹ";
      emptyMsg = "کوئی فارم رجسٹرڈ نہیں ہے";
      regBtn = "فارم رجسٹر کریں";
      sectionCrops = "موجودہ فصلیں";
      sectionInsights = "سمارٹ معلومات";
      areaLabel = "کل رقبہ";
      dateLabel = "کاشت کی تاریخ";
      addCropBtn = "فصل شامل کریں";
      insight1 = "اگلی آبپاشی 2 دنوں میں ہونی ہے";
      insight2 = "گندم کے لیے بہترین موسم ہے";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "FARM MANAGEMENT";
      emptyMsg = "Koi Farm registered nahi hai";
      regBtn = "Farm Register Karein";
      sectionCrops = "CURRENT CROPS";
      sectionInsights = "SMART INSIGHTS";
      areaLabel = "TOTAL AREA";
      dateLabel = "SOWING DATE";
      addCropBtn = "ADD CROP";
      insight1 = "Agli abpashi 2 din mein zaroori hai";
      insight2 = "Wheat ke liye behtareen mausam hai";
    } else {
      appBarTitle = "FARM MANAGEMENT";
      emptyMsg = "No Farm Registered";
      regBtn = "Register Farm";
      sectionCrops = "CURRENT CROPS";
      sectionInsights = "SMART INSIGHTS";
      areaLabel = "TOTAL AREA";
      dateLabel = "SOWING DATE";
      addCropBtn = "ADD CROP";
      insight1 = "Next irrigation due in 2 days";
      insight2 = "Optimal climate for Wheat";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(appBarTitle,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // BACKGROUND DECORATION: Soft lime glow in the corner
          Positioned(
            top: -100,
            right: -50,
            child: _buildBlurCircle(const Color(0xFFC5FF4A).withValues(alpha: 0.05)),
          ),
          // DISPLAY LOGIC: Show empty state or farm dashboard based on data availability
          farmData == null ? _buildEmptyState() : _buildFarmDashboard(),
        ],
      ),
      // FAB: Trigger for adding a new crop
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewCropDialog(),
        backgroundColor: const Color(0xFFC5FF4A),
        icon: const Icon(Icons.add_rounded, color: Colors.black),
        label: Text(addCropBtn, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }

  // HELPER: Builds a blurred decorative circle
  Widget _buildBlurCircle(Color color) {
    return Container(
      width: 300, height: 300,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80), child: Container()),
    );
  }

  // WIDGET: UI shown when no farm is registered
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.agriculture_rounded, size: 80, color: Colors.white10),
          const SizedBox(height: 20),
          Text(emptyMsg, style: const TextStyle(color: Colors.white38, fontSize: 16)),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: _buildModernButton(regBtn, () {}),
          ),
        ],
      ),
    );
  }

  // WIDGET: Main dashboard showing farm info, crops, and AI insights
  Widget _buildFarmDashboard() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 120, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFarmHeader(), // Farm name and location card
          const SizedBox(height: 40),
          _buildSectionTitle(sectionCrops),
          const SizedBox(height: 15),
          ...myCrops.map((crop) => _buildModernCropCard(crop)).toList(), // Dynamic crop list
          const SizedBox(height: 40),
          _buildSectionTitle(sectionInsights),
          const SizedBox(height: 15),
          _buildModernInsight(insight1, Icons.water_drop_rounded, Colors.blueAccent),
          const SizedBox(height: 12),
          _buildModernInsight(insight2, Icons.wb_cloudy_rounded, Colors.orangeAccent),
        ],
      ),
    );
  }

  // WIDGET: Header card displaying the farm's branding
  Widget _buildFarmHeader() {
    String farmNameDisplay = farmData!['name']!;
    if (widget.selectedLanguage == 'Urdu' && farmNameDisplay == "My Farm") farmNameDisplay = "میرا فارم";

    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF0A0E0A)]),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(farmNameDisplay,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white)),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.location_on_rounded, size: 16, color: Color(0xFFC5FF4A)),
                    const SizedBox(width: 5),
                    Text(farmData!['location']!, style: const TextStyle(color: Colors.white60)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFC5FF4A).withValues(alpha: 0.1), shape: BoxShape.circle),
            child: const Icon(Icons.eco_rounded, color: Color(0xFFC5FF4A), size: 30),
          )
        ],
      ),
    );
  }

  // HELPER: Small section titles for dashboard groups
  Widget _buildSectionTitle(String title) {
    return Text(title,
        style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 12));
  }

  // WIDGET: Individual card displaying crop-specific details
  Widget _buildModernCropCard(Map<String, String> crop) {
    String name = crop['name']!;
    String area = crop['area']!;
    String status = crop['status']!;

    if(widget.selectedLanguage == 'Urdu') {
      name = crop['nameUrdu'] ?? name;
      area = crop['areaUrdu'] ?? area;
      status = crop['statusUrdu'] ?? status;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF161D16),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.green.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.grass_rounded, color: Colors.greenAccent, size: 24),
              ),
              const SizedBox(width: 15),
              Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              const Spacer(),
              _buildStatusBadge(status),
            ],
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 15), child: Divider(color: Colors.white10)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDetailItem(areaLabel, area),
              _buildDetailItem(dateLabel, crop['sowingDate']!),
            ],
          )
        ],
      ),
    );
  }

  // HELPER: Small colored badge for crop status (e.g., Growing)
  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: Colors.greenAccent.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: const TextStyle(color: Colors.greenAccent, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  // HELPER: Vertical label-value pair for crop details
  Widget _buildDetailItem(String label, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 1)),
        const SizedBox(height: 4),
        Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white)),
      ],
    );
  }

  // WIDGET: Colored strip for AI-powered farm insights
  Widget _buildModernInsight(String text, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 15),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14))),
        ],
      ),
    );
  }

  // MODAL: Bottom sheet for registering a new crop with date picker
  void _showNewCropDialog() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController areaController = TextEditingController();
    final TextEditingController dateController = TextEditingController();

    String dTitle = "Register New Crop", h1 = "Crop Type", h2 = "Area (e.g. 5 Acres)", h3 = "Sowing Date", bText = "Confirm & Add Crop";
    if (widget.selectedLanguage == "Urdu") {
      dTitle = "نئی فصل درج کریں"; h1 = "فصل کی قسم"; h2 = "رقبہ (مثلاً 5 ایکڑ)"; h3 = "کاشت کی تاریخ"; bText = "تصدیق کریں اور شامل کریں";
    }

    // FUNCTION: Logic for date selection within the modal
    Future<void> _selectDate(BuildContext context, StateSetter setModalState) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2030),
        builder: (context, child) {
          return Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: const ColorScheme.dark(primary: Color(0xFFC5FF4A), onPrimary: Colors.black, surface: Color(0xFF161D16)),
            ),
            child: child!,
          );
        },
      );
      if (picked != null) {
        setModalState(() {
          dateController.text = DateFormat('dd MMMM yyyy').format(picked);
        });
      }
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 25, right: 25, top: 25),
          decoration: const BoxDecoration(
            color: Color(0xFF0E140E),
            borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(10)))),
              const SizedBox(height: 25),
              Text(dTitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 25),
              _buildModernTextField(h1, nameController, Icons.eco_rounded),
              _buildModernTextField(h2, areaController, Icons.straighten_rounded),
              GestureDetector(
                onTap: () => _selectDate(context, setModalState),
                child: AbsorbPointer(
                  child: _buildModernTextField(h3, dateController, Icons.calendar_today_rounded),
                ),
              ),
              const SizedBox(height: 30),
              _buildModernButton(bText, () {
                if (nameController.text.isNotEmpty && dateController.text.isNotEmpty) {
                  setState(() {
                    myCrops.add({
                      "name": nameController.text,
                      "nameUrdu": nameController.text,
                      "area": areaController.text,
                      "areaUrdu": areaController.text,
                      "sowingDate": dateController.text,
                      "status": "Growing",
                      "statusUrdu": "اگ رہی ہے",
                    });
                  });
                  Navigator.pop(context);
                }
              }),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // HELPER: Modern glass-style text input field
  Widget _buildModernTextField(String hint, TextEditingController controller, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white24),
          prefixIcon: Icon(icon, color: const Color(0xFFC5FF4A), size: 20),
          filled: true,
          fillColor: Colors.white.withValues(alpha: 0.05),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  // HELPER: Primary action button for modals and forms
  Widget _buildModernButton(String label, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFC5FF4A),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: Text(label, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 1)),
      ),
    );
  }
}