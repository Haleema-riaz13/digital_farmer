import 'package:flutter/material.dart';
import 'dart:ui'; // Used for Glassmorphism and Blur effects
import 'register_screen.dart';
import 'forgot_password_screen.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  final String selectedLanguage; // Language preference received from the previous screen

  const LoginScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controllers to capture user input from text fields
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  // State variables for UI behavior
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  // Localized string variables
  late String title, subtitle, idLabel, idHint, passLabel, passHint, rememberMe, forgotPass, signInBtn, orDivider, socialBtn, newUser, createAcc;

  @override
  void initState() {
    super.initState();
    _initializeText(); // Setting up localized text based on language choice
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English strings
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      title = "خوش آمدید";
      subtitle = "اپنے ڈیجیٹل فارم پروفائل کو منظم کرنے کے لیے لاگ ان کریں۔";
      idLabel = "صارف نام یا فون";
      idHint = "صارف نام یا موبائل نمبر درج کریں";
      passLabel = "محفوظ پاس ورڈ";
      passHint = "••••••••";
      rememberMe = "مجھے یاد رکھیں";
      forgotPass = "پاس ورڈ بھول گئے؟";
      signInBtn = "سائن ان کریں";
      orDivider = "یا";
      socialBtn = "گوگل کے ساتھ جاری رکھیں";
      newUser = "ڈیجیٹل فارمر پر نئے ہیں؟ ";
      createAcc = "اکاؤنٹ بنائیں";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      title = "Welcome Back!";
      subtitle = "Apne digital farm profile ko manage karne ke liye login karein.";
      idLabel = "Username ya Phone";
      idHint = "Username ya mobile number likhein";
      passLabel = "Secure Password";
      passHint = "••••••••";
      rememberMe = "Mujhe yaad rakhein";
      forgotPass = "Password bhool gaye?";
      signInBtn = "SIGN IN";
      orDivider = "YA";
      socialBtn = "Google ke sath jari rakhein";
      newUser = "Digital Farmer par naye hain? ";
      createAcc = "Account Banayein";
    } else {
      // Default English localization
      title = "Welcome Back!";
      subtitle = "Login to manage your digital farm profile.";
      idLabel = "Username or Phone";
      idHint = "Enter username or phone number";
      passLabel = "Secure Password";
      passHint = "••••••••";
      rememberMe = "Remember me";
      forgotPass = "Forgot Password?";
      signInBtn = "SIGN IN";
      orDivider = "OR";
      socialBtn = "Continue with Google";
      newUser = "New to Digital Farmer? ";
      createAcc = "Create Account";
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

  // FUNCTION: Validates credentials and handles the login transition
  void _handleLogin() {
    final identifier = _identifierController.text.trim();
    final pass = _passController.text;

    // Basic identifier validation
    if (identifier.isEmpty || identifier.length < 3) {
      _showError(widget.selectedLanguage == 'Urdu' ? "براہ کرم درست صارف نام یا فون نمبر درج کریں!" : "Please enter a valid Username or Phone number!");
      return;
    }

    // Password complexity check: Capital letter, Small letters, Digits, and 1 Special Character
    RegExp specialCharRegExp = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
    int specialCharCount = specialCharRegExp.allMatches(pass).length;
    bool startsWithCapital = RegExp(r'^[A-Z]').hasMatch(pass);
    bool hasSmallLetters = RegExp(r'[a-z]').hasMatch(pass);
    bool hasDigits = RegExp(r'[0-9]').hasMatch(pass);
    bool hasOneSpecial = specialCharCount == 1;

    if (!startsWithCapital) {
      _showError(widget.selectedLanguage == 'Urdu' ? "پاس ورڈ بڑے حرف سے شروع ہونا چاہیے!" : "Password must start with a Capital letter!");
      return;
    }
    if (!hasSmallLetters || !hasDigits || !hasOneSpecial) {
      _showError(widget.selectedLanguage == 'Urdu' ? "پاس ورڈ میں چھوٹے حروف، ہندسہ اور ایک خاص علامت ہونی چاہیے!" : "Password must include small letters, a digit, and 1 special char!");
      return;
    }

    // Navigate to Dashboard upon successful validation
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen(selectedLanguage: widget.selectedLanguage))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      body: Stack(
        children: [
          // BACKGROUND IMAGE: Full screen background with dark overlay
          Positioned.fill(
            child: Image.asset(
              'assets/img.png',
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.7),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          // DECORATIVE BLUR: Soft lime-green glow in the corner
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFC5FF4A).withValues(alpha: 0.15),
              ),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50), child: Container()),
            ),
          ),
          SafeArea(
            child: SizedBox.expand(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      title,
                      style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: -1),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.white60, fontSize: 16, fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(height: 50),

                    // INPUT FIELDS
                    _buildModernField(
                      label: idLabel,
                      hint: idHint,
                      icon: Icons.person_pin_rounded,
                      controller: _identifierController,
                    ),
                    const SizedBox(height: 20),
                    _buildModernField(
                      label: passLabel,
                      hint: passHint,
                      icon: Icons.lock_person_outlined,
                      isPassword: true,
                      controller: _passController,
                    ),

                    // REMEMBER ME & FORGOT PASSWORD ROW
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              height: 24, width: 24,
                              child: Checkbox(
                                value: _rememberMe,
                                activeColor: const Color(0xFFC5FF4A),
                                checkColor: Colors.black,
                                side: const BorderSide(color: Colors.white38),
                                onChanged: (val) => setState(() => _rememberMe = val!),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(rememberMe, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                          ],
                        ),
                        TextButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPasswordScreen(selectedLanguage: widget.selectedLanguage))),
                          child: Text(forgotPass, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, fontSize: 13)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // MAIN LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFC5FF4A),
                          foregroundColor: Colors.black,
                          elevation: 15,
                          shadowColor: const Color(0xFFC5FF4A).withValues(alpha: 0.4),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        ),
                        child: Text(
                          signInBtn,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // DIVIDER
                    Row(
                      children: [
                        const Expanded(child: Divider(color: Colors.white12)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text(orDivider, style: const TextStyle(color: Colors.white24, fontSize: 12)),
                        ),
                        const Expanded(child: Divider(color: Colors.white12)),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // SOCIAL LOGIN BUTTON
                    _buildSocialButton(socialBtn),
                    const SizedBox(height: 40),

                    // NAVIGATION TO REGISTRATION
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(selectedLanguage: widget.selectedLanguage))),
                        child: RichText(
                          text: TextSpan(
                            text: newUser,
                            style: const TextStyle(color: Colors.white60),
                            children: [
                              TextSpan(
                                text: createAcc,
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
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: TextField(
                controller: controller,
                obscureText: isPassword ? !_isPasswordVisible : false,
                style: const TextStyle(color: Colors.white, fontSize: 16),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
                  prefixIcon: Icon(icon, color: const Color(0xFFC5FF4A), size: 20),
                  suffixIcon: isPassword
                      ? IconButton(
                    icon: Icon(_isPasswordVisible ? Icons.visibility_rounded : Icons.visibility_off_rounded, color: Colors.white38),
                    onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                  )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // HELPER WIDGET: Builds a secondary social action button (e.g., Google)
  Widget _buildSocialButton(String text) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: InkWell(
        onTap: () {}, // Google Auth integration point
        borderRadius: BorderRadius.circular(18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.g_mobiledata, color: Colors.white, size: 40),
            const SizedBox(width: 10),
            Text(text, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}