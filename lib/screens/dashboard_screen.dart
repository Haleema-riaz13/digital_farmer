import 'package:flutter/material.dart';
import 'dart:ui';

// Screens Imports
import 'profile_screen.dart';
import 'login_screen.dart';
import 'my_farm_screen.dart';
import 'sensor_data_screen.dart';
import 'scan_screen.dart';
import 'expert_tips_screen.dart';
import 'finance_screen.dart';
import 'recommendations_screen.dart';
import 'privacy_policy_screen.dart';
import 'terms_of_service_screen.dart';
import 'market_prices_screen.dart';
import 'weather_forecast_screen.dart';
import 'farmer_community_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String selectedLanguage;
  const DashboardScreen({super.key, this.selectedLanguage = "English"});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Logic states for navigation and UI appearance
  int _selectedIndex = 0;
  late String _activeDrawerItem;
  bool _isDarkMode = true;
  bool _notificationsEnabled = true;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    // Initialize the active item based on language
    _activeDrawerItem = widget.selectedLanguage == "Urdu" ? "ڈیش بورڈ" : "Dashboard";
  }

  @override
  Widget build(BuildContext context) {
    // List of core screens for the Bottom Navigation Bar
    final List<Widget> _screens = [
      DashboardContent(scaffoldKey: _scaffoldKey, selectedLanguage: widget.selectedLanguage),
      ScanScreen(selectedLanguage: widget.selectedLanguage),
      FinanceScreen(selectedLanguage: widget.selectedLanguage),
      ProfileScreen(selectedLanguage: widget.selectedLanguage),
    ];

    return Scaffold(
      key: _scaffoldKey,
      extendBody: true, // Content flows behind the floating navigation bar
      backgroundColor: const Color(0xFF0A0E0A),
      drawer: _buildFuturisticDrawer(),
      body: Stack(
        children: [
          _screens[_selectedIndex],
          _buildFloatingBottomNav(),
        ],
      ),
    );
  }

  // --- MODERN FLOATING NAVIGATION BAR ---
  // A glassmorphism bar positioned at the bottom center of the screen
  Widget _buildFloatingBottomNav() {
    return Positioned(
      bottom: 25,
      left: 20,
      right: 20,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            height: 75,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(Icons.grid_view_rounded, 0),
                _navItem(Icons.qr_code_scanner_rounded, 1),
                _navItem(Icons.wallet_rounded, 2),
                _navItem(Icons.person_rounded, 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper for individual navigation items with active animation
  Widget _navItem(IconData icon, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFC5FF4A) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.black : Colors.white60,
          size: 26,
        ),
      ),
    );
  }

  // --- FUTURISTIC DRAWER ---
  // Side menu for auxiliary settings and extra farm services
  Widget _buildFuturisticDrawer() {
    String dContent, sContent, aContent, hContent, alContent, lContent;
    String communityForum, marketPrice, weatherForecast;

    // Localization strings for Drawer items
    if (widget.selectedLanguage == "Urdu") {
      dContent = "ڈیش بورڈ"; sContent = "ترتیبات"; aContent = "ظاہری شکل";
      hContent = "فارم کی تاریخ"; alContent = "انتباہات"; lContent = "لاگ آؤٹ";
      communityForum = "کسان اتحاد (کمیونٹی)"; marketPrice = "مارکیٹ ریٹ";
      weatherForecast = "موسم کی صورتحال";
    } else if (widget.selectedLanguage == "Roman Urdu") {
      dContent = "Dashboard"; sContent = "Settings"; aContent = "Appearance";
      hContent = "Farm ki History"; alContent = "Alerts"; lContent = "Logout Karein";
      communityForum = "Community Forum"; marketPrice = "Market Rate";
      weatherForecast = "Mausam ki Forecast";
    } else {
      dContent = "Dashboard"; sContent = "Settings"; aContent = "Appearance";
      hContent = "Farm History"; alContent = "Alerts"; lContent = "Logout";
      communityForum = "Farmer's Community"; marketPrice = "Market Prices";
      weatherForecast = "Weather Forecast";
    }

    return Drawer(
      backgroundColor: const Color(0xFF0E140E),
      child: Column(
        children: [
          _buildDrawerHeader(),
          const SizedBox(height: 20),
          _drawerTile(Icons.grid_view_rounded, dContent, isSelected: _activeDrawerItem == dContent, onTap: () {
            setState(() => _activeDrawerItem = dContent);
            Navigator.pop(context);
          }),
          _drawerTile(Icons.settings_outlined, sContent, onTap: () => _showSettingsDialog()),
          _drawerTile(_isDarkMode ? Icons.wb_sunny : Icons.nightlight_round, aContent, onTap: () {
            setState(() => _isDarkMode = !_isDarkMode);
          }),
          _drawerTile(Icons.history, hContent, onTap: () => _showHistorySheet()),

          // Community Forum Navigation
          _drawerTile(Icons.groups_rounded, communityForum, onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(
                builder: (context) => FarmerCommunityScreen(selectedLanguage: widget.selectedLanguage)
            ));
          }),

          // Weather Forecast Navigation
          _drawerTile(Icons.cloud_queue_rounded, weatherForecast, onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(
                builder: (context) => WeatherForecastScreen(selectedLanguage: widget.selectedLanguage)
            ));
          }),

          // Market Rates Navigation
          _drawerTile(Icons.bar_chart_rounded, marketPrice, onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(
                builder: (context) => MarketPricesScreen(selectedLanguage: widget.selectedLanguage)
            ));
          }),

          _drawerTile(Icons.notifications_none, alContent, onTap: () => _showAlertsDialog()),
          const Divider(color: Colors.white10, height: 40, indent: 20, endIndent: 20),
          _drawerTile(Icons.logout, lContent, isLogout: true, onTap: () => _showLogoutConfirmation()),
        ],
      ),
    );
  }

  // WIDGET: Stylized green header for the Side Drawer
  Widget _buildDrawerHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 80, left: 20, bottom: 30),
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF1B5E20),
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(50)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.eco_rounded, size: 40, color: Color(0xFFC5FF4A)),
          SizedBox(height: 15),
          Text("DIGITAL", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 2)),
          Text("FARMER", style: TextStyle(color: Color(0xFFC5FF4A), fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 2)),
        ],
      ),
    );
  }

  // Helper for Drawer list items
  Widget _drawerTile(IconData icon, String title, {bool isLogout = false, bool isSelected = false, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: isLogout ? Colors.redAccent : (isSelected ? const Color(0xFFC5FF4A) : Colors.white70)),
      title: Text(title, style: TextStyle(color: isLogout ? Colors.redAccent : Colors.white, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      onTap: onTap,
    );
  }

  // DIALOG: App Settings including Notification toggle and legal links
  void _showSettingsDialog() {
    String title = "App Settings", lang = "Language", notify = "Push Notifications",
        privacy = "Privacy Policy", terms = "Terms of Service", close = "Done";

    if(widget.selectedLanguage == "Urdu") {
      title = "ایپ کی ترتیبات"; lang = "زبان"; notify = "اطلاعات";
      privacy = "پرائیویسی پالیسی"; terms = "شرائط و ضوابط"; close = "مکمل";
    }
    else if(widget.selectedLanguage == "Roman Urdu") {
      title = "App Settings"; lang = "Zubaan"; notify = "Notifications";
      privacy = "Privacy Policy"; terms = "Terms & Conditions"; close = "Done";
    }

    showDialog(
        context: context,
        builder: (context) => StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
                backgroundColor: const Color(0xFF161D16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25), side: const BorderSide(color: Colors.white10)),
                title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                content: SizedBox(
                  width: double.maxFinite,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildSettingsTile(Icons.language, lang, widget.selectedLanguage, () {}),
                        const Divider(color: Colors.white10),
                        SwitchListTile(
                          secondary: const Icon(Icons.notifications_active_outlined, color: Color(0xFFC5FF4A)),
                          title: Text(notify, style: const TextStyle(color: Colors.white, fontSize: 14)),
                          value: _notificationsEnabled,
                          activeColor: const Color(0xFFC5FF4A),
                          onChanged: (val) {
                            setDialogState(() => _notificationsEnabled = val);
                            setState(() => _notificationsEnabled = val);
                          },
                        ),
                        const Divider(color: Colors.white10),
                        _buildSettingsTile(Icons.security, privacy, "", () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => PrivacyPolicyScreen(selectedLanguage: widget.selectedLanguage)),
                          );
                        }),
                        _buildSettingsTile(Icons.description_outlined, terms, "", () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => TermsOfServiceScreen(selectedLanguage: widget.selectedLanguage)),
                          );
                        }),
                        const SizedBox(height: 10),
                        const Text("App Version 1.0.2", style: TextStyle(color: Colors.white24, fontSize: 10)),
                      ],
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(close, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold))
                  )
                ],
              );
            }
        )
    );
  }

  // Helper for rows inside the settings dialog
  Widget _buildSettingsTile(IconData icon, String title, String trailing, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFC5FF4A), size: 22),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      trailing: Text(trailing, style: const TextStyle(color: Colors.white38, fontSize: 12)),
      onTap: onTap,
    );
  }

  // DIALOG: Modal showing farm irrigation history
  void _showHistorySheet() {
    String title = "Farm History";
    if(widget.selectedLanguage == "Urdu") title = "فارم کی تاریخ";
    else if(widget.selectedLanguage == "Roman Urdu") title = "Farm ki History";

    showModalBottomSheet(context: context, backgroundColor: const Color(0xFF0E140E), shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))), builder: (context) => Padding(
      padding: const EdgeInsets.all(20),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
        const ListTile(leading: Icon(Icons.water_drop, color: Colors.blue), title: Text("Irrigation Applied", style: TextStyle(color: Colors.white)), subtitle: Text("Yesterday", style: TextStyle(color: Colors.white60))),
      ]),
    ));
  }

  // DIALOG: Alerts viewer for soil moisture and environmental warnings
  void _showAlertsDialog() {
    showDialog(context: context, builder: (context) => AlertDialog(
      backgroundColor: const Color(0xFF161D16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text("Alert History", style: TextStyle(color: Colors.white)),
      content: const ListTile(leading: Icon(Icons.warning, color: Colors.orange), title: Text("Low Soil Moisture", style: TextStyle(color: Colors.white))),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK", style: TextStyle(color: Color(0xFFC5FF4A))))],
    ));
  }

  // DIALOG: Confirmation before ending the login session
  void _showLogoutConfirmation() {
    String title = "Logout", msg = "Are you sure?", cancel = "Cancel";
    if(widget.selectedLanguage == "Urdu") { title = "لاگ آؤٹ"; msg = "کیا آپ واقعی سائن آؤٹ کرنا چاہتے ہیں؟"; cancel = "منسوخ کریں"; }
    else if(widget.selectedLanguage == "Roman Urdu") { title = "Logout"; msg = "Kya aap sign out karna chahte hain?"; cancel = "Cancel"; }

    showDialog(context: context, builder: (context) => AlertDialog(
      backgroundColor: const Color(0xFF161D16),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(msg, style: const TextStyle(color: Colors.white70)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(cancel, style: const TextStyle(color: Colors.white60))),
        ElevatedButton(onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(selectedLanguage: widget.selectedLanguage)), (route) => false),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(title, style: const TextStyle(color: Colors.white))),
      ],
    ));
  }
}

// --- MAIN CONTENT UI ---
// Houses the greeting, weather status capsules, and Bento service grid
class DashboardContent extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  final String selectedLanguage;
  const DashboardContent({super.key, required this.scaffoldKey, required this.selectedLanguage});

  @override
  Widget build(BuildContext context) {
    String aiServiceLabel = "AI SERVICES";
    if (selectedLanguage == "Urdu") aiServiceLabel = "مصنوعی ذہانت کی خدمات";

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeroHeader(context),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                Text(aiServiceLabel, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, letterSpacing: 2, fontSize: 12)),
                const SizedBox(height: 20),
                _buildModernBentoGrid(context),
                const SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: Top Banner with Greeting and Weather Info
  Widget _buildHeroHeader(BuildContext context) {
    String greeting = "Assalam-o-Alaikum,";
    String name = "Digital Farmer";
    String tempLabel = "Temp";
    String moistLabel = "Moisture";
    String moistVal = "Good";

    if (selectedLanguage == "Urdu") {
      greeting = "،اسلام علیکم";
      name = "ڈیجیٹل کسان";
      tempLabel = "درجہ حرارت";
      moistLabel = "نمی";
      moistVal = "بہتر";
    } else if (selectedLanguage == "Roman Urdu") {
      greeting = "Assalam-o-Alaikum,";
      name = "Digital Kisan";
      tempLabel = "Temp";
      moistLabel = "Moisture";
      moistVal = "Behtar";
    }

    return Container(
      height: 380,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF1B5E20), Color(0xFF0A0E0A)]),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60)),
      ),
      child: Stack(
        children: [
          // Background graphic with subtle transparency
          Positioned.fill(child: Opacity(opacity: 0.3, child: Image.asset('assets/img1.png', fit: BoxFit.cover))),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(icon: const Icon(Icons.sort_rounded, color: Colors.white, size: 30), onPressed: () => scaffoldKey.currentState?.openDrawer()),
                      const CircleAvatar(backgroundColor: Color(0xFFC5FF4A), child: Icon(Icons.notifications_active_outlined, color: Colors.black)),
                    ],
                  ),
                  const Spacer(),
                  Text(greeting, style: const TextStyle(color: Colors.white60, fontSize: 18)),
                  Text(name, style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 25),
                  Row(
                    children: [
                      _buildStatusCapsule(Icons.thermostat_rounded, "32°C", tempLabel),
                      const SizedBox(width: 15),
                      _buildStatusCapsule(Icons.water_drop_rounded, moistVal, moistLabel),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper for small status indicators (Temperature, Moisture)
  Widget _buildStatusCapsule(IconData icon, String val, String label) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withValues(alpha: 0.1))),
          child: Row(children: [
            Icon(icon, color: const Color(0xFFC5FF4A), size: 18),
            const SizedBox(width: 8),
            Text(val, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ]),
        ),
      ),
    );
  }

  // GRID: Organizes farm services into a modern Bento layout
  Widget _buildModernBentoGrid(BuildContext context) {
    String t1, t2, t3, t3Sub, t4, t5;

    if (selectedLanguage == "Urdu") {
      t1 = "میرا فارم"; t2 = "لائیو سینسرز"; t3 = "بیماری کی تشخیص"; t3Sub = "پتوں کا تجزیہ"; t4 = "ماہرانہ مشورے"; t5 = "سفارشات";
    } else if (selectedLanguage == "Roman Urdu") {
      t1 = "Mera Farm"; t2 = "Live Sensors"; t3 = "Diagnosis"; t3Sub = "Paton ka tajziya"; t4 = "Expert Tips"; t5 = "Recommendations";
    } else {
      t1 = "My Farm"; t2 = "Live Sensors"; t3 = "AI Diagnosis"; t3Sub = "Instant leaf analysis"; t4 = "Expert Tips"; t5 = "Recommendations";
    }

    return Column(
      children: [
        Row(children: [
          _bentoCard(context, t1, Icons.agriculture, Colors.greenAccent, MyFarmScreen(selectedLanguage: selectedLanguage)),
          const SizedBox(width: 15),
          _bentoCard(context, t2, Icons.sensors, Colors.blueAccent, SensorDataScreen(selectedLanguage: selectedLanguage)),
        ]),
        const SizedBox(height: 15),
        _fullWidthBento(context, t3, t3Sub, Icons.qr_code_scanner_rounded, Colors.orangeAccent, ScanScreen(selectedLanguage: selectedLanguage)),
        const SizedBox(height: 15),
        Row(children: [
          _bentoCard(context, t4, Icons.tips_and_updates_rounded, Colors.purpleAccent, ExpertTipsScreen(selectedLanguage: selectedLanguage)),
          const SizedBox(width: 15),
          _bentoCard(context, t5, Icons.psychology_rounded, Colors.amberAccent, RecommendationsScreen(selectedLanguage: selectedLanguage)),
        ]),
      ],
    );
  }

  // Small square service card for the Bento grid
  Widget _bentoCard(BuildContext context, String title, IconData icon, Color color, Widget screen) {
    return Expanded(
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
        child: Container(
          height: 160,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: const Color(0xFF161D16), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white.withValues(alpha: 0.05))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: color, size: 32),
            const Spacer(),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                title,
                maxLines: 1,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // Highlighted full-width service card (typically for high-use AI features)
  Widget _fullWidthBento(BuildContext context, String title, String sub, IconData icon, Color color, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
      child: Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(gradient: LinearGradient(colors: [const Color(0xFF161D16), color.withValues(alpha: 0.05)]), borderRadius: BorderRadius.circular(35), border: Border.all(color: Colors.white.withValues(alpha: 0.05))),
        child: Row(children: [
          Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(icon, color: color, size: 30)),
          const SizedBox(width: 20),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            Text(sub, style: const TextStyle(color: Colors.white38, fontSize: 12)),
          ])),
        ]),
      ),
    );
  }
}