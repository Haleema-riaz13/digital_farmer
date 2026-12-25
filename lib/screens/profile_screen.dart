import 'package:flutter/material.dart';
import 'dart:ui'; // Used for Glassmorphism and Blur effects
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String selectedLanguage; // Receives the selected language preference
  const ProfileScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Mock data for region selection and toggle states
  final List<String> regions = ["Punjab", "Sindh", "KPK", "Balochistan", "Gilgit Baltistan", "Azad Kashmir"];
  String? selectedRegion = "Punjab";

  bool _soilAlertsOn = true;
  bool _profileHidden = false;

  // Localized string variables for the UI
  late String profileName, accountIdLabel, sectionAccount, sectionSecurity,
      optPersonal, optPersonalSub, optFarm, optFarmSub,
      optPrivacy, optPrivacySub, optHelp, optHelpSub, signOutBtn;

  @override
  void initState() {
    super.initState();
    _initializeText(); // Setting up localized text on startup
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English strings
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      profileName = "تصدیق شدہ صارف";
      accountIdLabel = "اکاؤنٹ آئی ڈی";
      sectionAccount = "اکاؤنٹ کی ترتیبات";
      sectionSecurity = "سیکیورٹی اور مدد";
      optPersonal = "ذاتی معلومات";
      optPersonalSub = "اپنی تفصیلات دیکھیں اور تبدیل کریں";
      optFarm = "فارم کی ترجیحات";
      optFarmSub = "اپنے فیلڈ کی سیٹنگز ترتیب دیں";
      optPrivacy = "رازداری اور سیکیورٹی";
      optPrivacySub = "پاس ورڈ اور ڈیٹا کا انتظام کریں";
      optHelp = "مدد اور سپورٹ";
      optHelpSub = "ماہرانہ مدد حاصل کریں";
      signOutBtn = "سائن آؤٹ";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      profileName = "Authorized Personnel";
      accountIdLabel = "Account ID";
      sectionAccount = "Account Settings";
      sectionSecurity = "Security aur Help";
      optPersonal = "Zaati Maalumat";
      optPersonalSub = "Details dekhein aur tabdeel karein";
      optFarm = "Farm ki Preferences";
      optFarmSub = "Field settings set karein";
      optPrivacy = "Privacy aur Security";
      optPrivacySub = "Password aur data manage karein";
      optHelp = "Madad aur Support";
      optHelpSub = "Expert se madad lein";
      signOutBtn = "LOGOUT KAREIN";
    } else {
      // Default English localization
      profileName = "Authorized Personnel";
      accountIdLabel = "Account ID";
      sectionAccount = "Account Settings";
      sectionSecurity = "Security & Help";
      optPersonal = "Personal Information";
      optPersonalSub = "View and edit your details";
      optFarm = "Farm Preferences";
      optFarmSub = "Configure your field settings";
      optPrivacy = "Privacy & Security";
      optPrivacySub = "Manage passwords and data";
      optHelp = "Help & Support";
      optHelpSub = "Get expert assistance";
      signOutBtn = "SIGN OUT";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // BACKGROUND DECORATION: Soft green blur effect for a modern dark-theme feel
          Positioned(
            top: 150,
            left: -100,
            child: _buildBlurCircle(const Color(0xFF1B5E20).withValues(alpha: 0.1)),
          ),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                _buildModernProfileHeader(), // Profile picture and ID section
                const SizedBox(height: 30),
                _buildModernSectionTitle(sectionAccount),
                _buildModernProfileOption(Icons.person_outline_rounded, optPersonal, optPersonalSub, () => _showEditProfileDialog()),
                _buildModernProfileOption(Icons.agriculture_rounded, optFarm, optFarmSub, () => _showFarmPreferencesDialog()),
                const SizedBox(height: 20),
                _buildModernSectionTitle(sectionSecurity),
                _buildModernProfileOption(Icons.shield_outlined, optPrivacy, optPrivacySub, () => _showPrivacyDialog()),
                _buildModernProfileOption(Icons.headset_mic_outlined, optHelp, optHelpSub, () => _showHelpSupportDialog()),
                const SizedBox(height: 40),
                _buildModernLogoutButton(), // Bottom Logout trigger
                const SizedBox(height: 120),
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
      width: 300, height: 300,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90), child: Container()),
    );
  }

  // WIDGET: Modern Header with Profile Avatar and Edit button
  Widget _buildModernProfileHeader() {
    String ghostLabel = (widget.selectedLanguage == 'Urdu') ? "خفیہ پروفائل" : "Hidden Profile";
    if (widget.selectedLanguage == 'Roman Urdu') ghostLabel = "Khufiya Profile";

    String displayName = _profileHidden ? ghostLabel : profileName;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 80, bottom: 50),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1B5E20), Color(0xFF0A0E0A)],
        ),
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60)),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              // Opacity logic for "Ghost Mode"
              Opacity(
                opacity: _profileHidden ? 0.3 : 1.0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Color(0xFFC5FF4A), shape: BoxShape.circle),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundColor: Color(0xFF161D16),
                    child: Icon(Icons.person_rounded, size: 60, color: Color(0xFFC5FF4A)),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 5,
                child: GestureDetector(
                  onTap: () => _showImageSourceSheet(), // Trigger camera/gallery selection
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle, border: Border.all(color: const Color(0xFFC5FF4A), width: 2)),
                    child: const Icon(Icons.edit_rounded, size: 16, color: Color(0xFFC5FF4A)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            displayName,
            style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 1),
          ),
          const SizedBox(height: 5),
          Text("$accountIdLabel: #DF-9920", style: TextStyle(color: Colors.white.withValues(alpha: 0.4), fontSize: 13, letterSpacing: 1)),
        ],
      ),
    );
  }

  // HELPER: Styled section header for settings groups
  Widget _buildModernSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title.toUpperCase(),
            style: const TextStyle(color: Color(0xFFC5FF4A), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 2)),
      ),
    );
  }

  // WIDGET: Reusable row for profile settings with icons and labels
  Widget _buildModernProfileOption(IconData icon, String title, String subtitle, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF161D16),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: const Color(0xFFC5FF4A).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: const Color(0xFFC5FF4A), size: 24),
          ),
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(subtitle, style: TextStyle(color: Colors.white.withValues(alpha: 0.4), fontSize: 12)),
          trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.white24),
        ),
      ),
    );
  }

  // WIDGET: Specialized Logout button with red accent theme
  Widget _buildModernLogoutButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: InkWell(
        onTap: () => _showLogoutConfirmation(),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
              color: Colors.redAccent.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.redAccent.withValues(alpha: 0.1))
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
              const SizedBox(width: 12),
              Text(signOutBtn, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 2))
            ],
          ),
        ),
      ),
    );
  }

  // DIALOG: Image source picker for profile photo
  void _showImageSourceSheet() {
    String title = "Upload Profile Photo";
    String cam = "Camera";
    String gal = "Gallery";

    if (widget.selectedLanguage == 'Urdu') {
      title = "پروفائل فوٹو اپ لوڈ کریں"; cam = "کیمرہ"; gal = "گیلری";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "Photo Upload Karein"; cam = "Camera"; gal = "Gallery";
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(30),
        decoration: const BoxDecoration(color: Color(0xFF0E140E), borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 25),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSourceOption(Icons.camera_enhance_rounded, cam, () {}),
                _buildSourceOption(Icons.filter_rounded, gal, () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // HELPER: Individual source icons for photo upload
  Widget _buildSourceOption(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: () { Navigator.pop(context); onTap(); },
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: const Color(0xFFC5FF4A).withValues(alpha: 0.1),
            child: Icon(icon, color: const Color(0xFFC5FF4A), size: 28),
          ),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w500, fontSize: 12)),
        ],
      ),
    );
  }

  // DIALOG: Edit Profile Modal with text fields
  void _showEditProfileDialog() {
    String title = "UPDATE PROFILE";
    String save = "SAVE CHANGES";
    String nameHint = "User Name";
    String phoneHint = "Contact Number";

    if (widget.selectedLanguage == 'Urdu') {
      title = "پروفائل اپ ڈیٹ کریں"; save = "تبدیلیاں محفوظ کریں"; nameHint = "صارف کا نام"; phoneHint = "رابطہ نمبر";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "PROFILE UPDATE"; save = "SAVE KAREIN"; nameHint = "Aap ka Naam"; phoneHint = "Phone Number";
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 25, right: 25, top: 25),
        decoration: const BoxDecoration(color: Color(0xFF0E140E), borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 25),
            _buildModernTextField(nameHint, Icons.person_rounded),
            _buildModernTextField(phoneHint, Icons.phone_rounded),
            const SizedBox(height: 15),
            _buildModernButton(save, () => Navigator.pop(context)),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // HELPER: Modern glass-style text field
  Widget _buildModernTextField(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: const Color(0xFFC5FF4A), size: 20),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white24, fontSize: 13),
          filled: true,
          fillColor: Colors.white.withValues(alpha: 0.05),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  // HELPER: Primary action button for modals
  Widget _buildModernButton(String label, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC5FF4A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
        child: Text(label, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, letterSpacing: 1)),
      ),
    );
  }

  // DIALOG: Security settings including Ghost Mode toggle
  void _showPrivacyDialog() {
    String title = "Privacy & Security";
    String ghost = "Ghost Mode";
    String del = "Delete Account";
    String close = "CLOSE";
    String pass = "Change Password";

    if (widget.selectedLanguage == 'Urdu') {
      title = "رازداری اور سیکیورٹی"; ghost = "گھوسٹ موڈ"; del = "اکاؤنٹ حذف کریں"; close = "بند کریں"; pass = "پاس ورڈ تبدیل کریں";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "Privacy aur Security"; ghost = "Khufiya Mode"; del = "Account Khatam Karein"; close = "BAND KAREIN"; pass = "Password Badlein";
    }

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF161D16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
          ),
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(leading: const Icon(Icons.lock_rounded, color: Color(0xFFC5FF4A)), title: Text(pass, style: const TextStyle(color: Colors.white70))),
              SwitchListTile(
                title: Text(ghost, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                value: _profileHidden,
                activeColor: const Color(0xFFC5FF4A),
                onChanged: (v) {
                  setDialogState(() => _profileHidden = v);
                  setState(() => _profileHidden = v);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                title: Text(del, style: const TextStyle(color: Colors.redAccent)),
                onTap: () => _showDeleteConfirmation(),
              ),
            ],
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(close, style: const TextStyle(color: Color(0xFFC5FF4A))))],
        ),
      ),
    );
  }

  // DIALOG: Confirmation for irreversible account deletion
  void _showDeleteConfirmation() {
    String title = "Irreversible Action";
    String msg = "This account deletion cannot be undone. All farm records will be purged.";
    String cancel = "CANCEL";
    String ok = "PURGE DATA";

    if (widget.selectedLanguage == 'Urdu') {
      title = "حتمی کارروائی"; msg = "یہ اکاؤنٹ حذف کرنا ناقابل واپسی عمل ہے۔ تمام ریکارڈ ختم کر دیا جائے گا۔"; cancel = "منسوخ کریں"; ok = "ڈیٹا ختم کریں";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "Final Action"; msg = "Account delete karne se saara data khatam ho jaye ga."; cancel = "CANCEL"; ok = "DATA DELETE KAREIN";
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0A0E0A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Colors.redAccent, width: 0.5)),
        title: Text(title, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        content: Text(msg, style: const TextStyle(color: Colors.white60)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(cancel, style: const TextStyle(color: Colors.white38))),
          ElevatedButton(
            onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(selectedLanguage: widget.selectedLanguage)), (route) => false),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: Text(ok, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // DIALOG: Cloud Sync and Alert settings for the Digital Farm
  void _showFarmPreferencesDialog() {
    String title = "Farm Dynamics";
    String alert = "Critical Alerts";
    String sync = "Cloud Sync";
    String mins = "Every 30 mins";
    String done = "DONE";

    if (widget.selectedLanguage == 'Urdu') {
      title = "فارم کی حرکیات"; alert = "اہم انتباہات"; sync = "کلاؤڈ سنک"; mins = "ہر 30 منٹ بعد"; done = "مکمل";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "Farm ki Dynamics"; alert = "Zaroori Alerts"; sync = "Cloud Sync"; mins = "Har 30 mins baad"; done = "DONE";
    }

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF161D16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
          ),
          title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: Text(alert, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                value: _soilAlertsOn,
                activeColor: const Color(0xFFC5FF4A),
                onChanged: (v) {
                  setDialogState(() => _soilAlertsOn = v);
                  setState(() => _soilAlertsOn = v);
                },
              ),
              ListTile(leading: const Icon(Icons.sync_rounded, color: Color(0xFFC5FF4A)), title: Text(sync, style: const TextStyle(color: Colors.white70)), subtitle: Text(mins, style: const TextStyle(color: Colors.white24))),
            ],
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(done, style: const TextStyle(color: Color(0xFFC5FF4A))))],
        ),
      ),
    );
  }

  // DIALOG: Help center with contact details for support
  void _showHelpSupportDialog() {
    String title = "AI SUPPORT CENTER";
    String neural = "Neural Network Support";
    String voice = "Voice Assistance";
    String doc = "Documentation";

    if (widget.selectedLanguage == 'Urdu') {
      title = "مصنوعی ذہانت سپورٹ سنٹر"; neural = "نیورل نیٹ ورک سپورٹ"; voice = "وائس اسسٹنس"; doc = "دستاویزات";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "AI SUPPORT CENTER"; neural = "AI Network Support"; voice = "Voice Assistance"; doc = "Kaaghazaat";
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(30),
        decoration: const BoxDecoration(color: Color(0xFF0E140E), borderRadius: BorderRadius.vertical(top: Radius.circular(40))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 25),
            _buildSupportTile(Icons.alternate_email_rounded, "ai.support@digitalfarmer.com", neural),
            _buildSupportTile(Icons.phone_in_talk_rounded, "+92 42 1234567", voice),
            _buildSupportTile(Icons.language_rounded, "DF.NeuralPortal.pk", doc),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // HELPER: Support row for contact information
  Widget _buildSupportTile(IconData icon, String title, String sub) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFFC5FF4A)),
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      subtitle: Text(sub, style: const TextStyle(color: Colors.white24, fontSize: 12)),
    );
  }

  // DIALOG: Final confirmation before ending the current session
  void _showLogoutConfirmation() {
    String title = "Terminate Session?";
    String msg = "You will need to re-authenticate to access your digital farm avatar.";
    String cancel = "CANCEL";
    String ok = "LOGOUT";

    if (widget.selectedLanguage == 'Urdu') {
      title = "سیشن ختم کریں؟"; msg = "آپ کو دوبارہ رسائی کے لیے تصدیق کرنی ہوگی۔"; cancel = "منسوخ کریں"; ok = "لاگ آؤٹ";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "Logout Karein?"; msg = "Aap ko dubara login karna pare ga."; cancel = "CANCEL"; ok = "LOGOUT";
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF0A0E0A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(msg, style: const TextStyle(color: Colors.white60)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(cancel, style: const TextStyle(color: Colors.white38))),
          ElevatedButton(
            onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => LoginScreen(selectedLanguage: widget.selectedLanguage)), (route) => false),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC5FF4A)),
            child: Text(ok, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}