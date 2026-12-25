import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui'; // Used for Glassmorphism and Blur effects
import 'dashboard_screen.dart';

class RegisterScreen extends StatefulWidget {
  final String selectedLanguage; // Language preference passed from the welcome/login screen

  const RegisterScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Controllers to capture user input from text fields
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();

  // State variables to toggle password visibility
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Localized string variables
  late String title, subtitle, nameLabel, nameHint, emailLabel, emailHint, phoneLabel, phoneHint,
      passLabel, passHint, confirmPassLabel, confirmPassHint, passRule, btnText, alreadyAccount, loginLink;

  @override
  void initState() {
    super.initState();
    _initializeText(); // Setting up text based on language choice on startup
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      title = "اکاؤنٹ بنائیں";
      subtitle = "آج ہی ڈیجیٹل فارمر کمیونٹی میں شامل ہوں۔";
      nameLabel = "پورا نام";
      nameHint = "اپنا نام درج کریں";
      emailLabel = "ای میل ایڈریس";
      emailHint = "example@gmail.com";
      phoneLabel = "فون نمبر";
      phoneHint = "03XXXXXXXXX";
      passLabel = "پاس ورڈ بنائیں";
      passHint = "••••••••";
      confirmPassLabel = "پاس ورڈ کی تصدیق کریں";
      confirmPassHint = "••••••••";
      passRule = " *بڑے حرف سے شروع کریں، 1 نمبر اور 1 خاص علامت شامل کریں۔";
      btnText = "پروفائل بنائیں";
      alreadyAccount = "پہلے سے اکاؤنٹ ہے؟ ";
      loginLink = "یہاں لاگ ان کریں";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "Account Banayein";
      subtitle = "Aaj hi Digital Farmer community join karein.";
      nameLabel = "Pura Naam";
      nameHint = "Apna naam likhein";
      emailLabel = "Email Address";
      emailHint = "example@gmail.com";
      phoneLabel = "Phone Number";
      phoneHint = "03XXXXXXXXX";
      passLabel = "Password Banayein";
      passHint = "••••••••";
      confirmPassLabel = "Password Confirm Karein";
      confirmPassHint = "••••••••";
      passRule = " *Capital letter se shuru karein, 1 number aur 1 special char dalein.";
      btnText = "PROFILE BANAYEIN";
      alreadyAccount = "Pehle se account hai? ";
      loginLink = "Yahan Login Karein";
    } else {
      // Default English localization
      title = "Create Account";
      subtitle = "Join the Digital Farmer community today.";
      nameLabel = "Full Name";
      nameHint = "Enter your name";
      emailLabel = "Email Address";
      emailHint = "example@gmail.com";
      phoneLabel = "Phone Number";
      phoneHint = "03XXXXXXXXX";
      passLabel = "Create Password";
      passHint = "••••••••";
      confirmPassLabel = "Confirm Password";
      confirmPassHint = "••••••••";
      passRule = " *Start with Capital, include 1 number & 1 special char.";
      btnText = "CREATE PROFILE";
      alreadyAccount = "Already have an account? ";
      loginLink = "Login Here";
    }
  }

  // HELPER: Displays a stylized SnackBar for validation errors
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(child: Text(message, style: const TextStyle(fontWeight: FontWeight.w600))),
          ],
        ),
        backgroundColor: Colors.redAccent.withValues(alpha: 0.9),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // FUNCTION: Validates inputs and handles the sign-up process
  void _handleSignUp() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final pass = _passController.text;
    final confirmPass = _confirmPassController.text;

    // Check for empty fields
    if (name.isEmpty || email.isEmpty || phone.isEmpty || pass.isEmpty || confirmPass.isEmpty) {
      _showError(widget.selectedLanguage == 'Urdu' ? "تمام فیلڈز پر کرنا ضروری ہیں!" : "All fields are required!");
      return;
    }

    // Validate Pakistani phone number length
    if (phone.length != 11) {
      _showError(widget.selectedLanguage == 'Urdu' ? "فون نمبر 11 ہندسوں کا ہونا چاہیے" : "Phone number must be 11 digits");
      return;
    }

    // Check if passwords match
    if (pass != confirmPass) {
      _showError(widget.selectedLanguage == 'Urdu' ? "پاس ورڈ مطابقت نہیں رکھتے!" : "Passwords do not match!");
      return;
    }

    // Validate password complexity (Starting with Capital Letter)
    if (!RegExp(r'^[A-Z]').hasMatch(pass)) {
      _showError(widget.selectedLanguage == 'Urdu' ? "پاس ورڈ بڑے حرف سے شروع ہونا چاہیے" : "Password must start with Capital");
      return;
    }

    FocusScope.of(context).unfocus(); // Close the keyboard

    // Navigate to Dashboard upon successful validation
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => DashboardScreen(selectedLanguage: widget.selectedLanguage)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // BACKGROUND IMAGE: Full screen with a dark overlay
          Positioned.fill(
            child: Image.asset(
              'assets/img.png',
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.75),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          // DECORATIVE BLUR: A soft lime glow in the bottom corner
          Positioned(
            bottom: -50,
            left: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFC5FF4A).withValues(alpha: 0.12),
              ),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40), child: Container()),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  // Back button to return to Login/Welcome screen
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: -1),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white60, fontSize: 16),
                  ),
                  const SizedBox(height: 35),

                  // INPUT FIELDS SECTION
                  _buildModernField(label: nameLabel, hint: nameHint, icon: Icons.person_outline, controller: _nameController),
                  const SizedBox(height: 18),
                  _buildModernField(label: emailLabel, hint: emailHint, icon: Icons.alternate_email_rounded, controller: _emailController),
                  const SizedBox(height: 18),
                  _buildModernField(
                      label: phoneLabel,
                      hint: phoneHint,
                      icon: Icons.phone_android_rounded,
                      controller: _phoneController,
                      isPhone: true,
                      maxLength: 11
                  ),
                  const SizedBox(height: 18),
                  _buildModernField(
                      label: passLabel,
                      hint: passHint,
                      icon: Icons.lock_outline_rounded,
                      controller: _passController,
                      isPassword: true,
                      isVisible: _isPasswordVisible,
                      onToggle: () => setState(() => _isPasswordVisible = !_isPasswordVisible)
                  ),
                  const SizedBox(height: 18),
                  _buildModernField(
                      label: confirmPassLabel,
                      hint: confirmPassHint,
                      icon: Icons.lock_reset_rounded,
                      controller: _confirmPassController,
                      isPassword: true,
                      isVisible: _isConfirmPasswordVisible,
                      onToggle: () => setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible)
                  ),
                  const SizedBox(height: 10),
                  Text(
                    passRule,
                    style: const TextStyle(color: Color(0xFFC5FF4A), fontSize: 11, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 40),

                  // REGISTER ACTION BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: _handleSignUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC5FF4A),
                        foregroundColor: Colors.black,
                        elevation: 12,
                        shadowColor: const Color(0xFFC5FF4A).withValues(alpha: 0.4),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      ),
                      child: Text(
                        btnText,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 1),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // NAVIGATION TO LOGIN
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: RichText(
                        text: TextSpan(
                          text: alreadyAccount,
                          style: const TextStyle(color: Colors.white60),
                          children: [
                            TextSpan(
                              text: loginLink,
                              style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, decoration: TextDecoration.underline),
                            ),
                          ],
                        ),
                      ),
                    ),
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

  // HELPER WIDGET: Builds a glass-style text input field
  Widget _buildModernField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isPassword = false,
    bool isVisible = false,
    bool isPhone = false,
    int? maxLength,
    VoidCallback? onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: TextField(
                controller: controller,
                maxLength: maxLength,
                keyboardType: isPhone ? TextInputType.number : TextInputType.text,
                inputFormatters: isPhone ? [FilteringTextInputFormatter.digitsOnly] : [],
                obscureText: isPassword ? !isVisible : false,
                style: const TextStyle(color: Colors.white, fontSize: 16),
                decoration: InputDecoration(
                  counterText: "",
                  hintText: hint,
                  hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
                  prefixIcon: Icon(icon, color: const Color(0xFFC5FF4A), size: 20),
                  suffixIcon: isPassword
                      ? IconButton(
                    icon: Icon(isVisible ? Icons.visibility_rounded : Icons.visibility_off_rounded, color: Colors.white38),
                    onPressed: onToggle,
                  )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}