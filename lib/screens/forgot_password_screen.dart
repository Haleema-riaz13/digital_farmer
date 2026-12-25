import 'package:flutter/material.dart';
import 'dart:ui'; // Used for Glassmorphism and Blur effects

class ForgotPasswordScreen extends StatefulWidget {
  final String selectedLanguage; // Receives the selected language preference

  const ForgotPasswordScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  // Controllers to manage user input for recovery and reset steps
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _newPassController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  // State variables for UI step tracking and password visibility
  bool _isPasswordVisible = false;
  bool _stepTwo = false; // Toggles between "Identify Account" and "Reset Password" steps

  // Localized string variables
  late String step1Title, step1Sub, step2Title, step2Sub, idLabel, idHint, passLabel, passHint,
      confPassLabel, confPassHint, continueBtn, updateBtn, successTitle, successMsg, successBtn;

  @override
  void initState() {
    super.initState();
    _initializeText(); // Setting up localized text based on language choice
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      step1Title = "پاس ورڈ بھول گئے؟";
      step1Sub = "پریشان نہ ہوں! اپنا اکاؤنٹ بحال کرنے کے لیے نیچے اپنی تفصیلات درج کریں۔";
      step2Title = "پاس ورڈ تبدیل کریں";
      step2Sub = "اپنے ڈیجیٹل فارم پروفائل کو محفوظ بنانے کے لیے ایک مضبوط نیا پاس ورڈ بنائیں۔";
      idLabel = "اکاؤنٹ کی شناخت";
      idHint = "ای میل یا فون نمبر";
      passLabel = "نیا محفوظ پاس ورڈ";
      passHint = "••••••••";
      confPassLabel = "نئے پاس ورڈ کی تصدیق کریں";
      confPassHint = "••••••••";
      continueBtn = "جاری رکھیں";
      updateBtn = "پاس ورڈ اپ ڈیٹ کریں";
      successTitle = "کامیابی!";
      successMsg = "آپ کا پاس ورڈ کامیابی کے ساتھ تبدیل کر دیا گیا ہے۔ اب آپ اپنی نئی تفصیلات کے ساتھ لاگ ان کر سکتے ہیں۔";
      successBtn = "لاگ ان پر واپس جائیں";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      step1Title = "Password Bhool Gaye?";
      step1Sub = "Fikar na karein! Account recover karne ke liye apni tafseelat darj karein.";
      step2Title = "Reset Password";
      step2Sub = "Apne digital farm profile ko safe banane ke liye naya password banayein.";
      idLabel = "Account Identifier";
      idHint = "Email ya Phone Number";
      passLabel = "Naya Secure Password";
      passHint = "••••••••";
      confPassLabel = "Confirm New Password";
      confPassHint = "••••••••";
      continueBtn = "JARI RAKHEIN";
      updateBtn = "PASSWORD UPDATE KAREIN";
      successTitle = "Success!";
      successMsg = "Aap ka password secure tareeqe se update ho gaya hai. Ab aap login kar sakte hain.";
      successBtn = "LOGIN PAR WAPAS JAYEIN";
    } else {
      // Default English localization
      step1Title = "Forgot Password?";
      step1Sub = "No worries! Enter your details below to recover your account.";
      step2Title = "Reset Password";
      step2Sub = "Create a strong new password to secure your digital farm profile.";
      idLabel = "Account Identifier";
      idHint = "Email or Phone Number";
      passLabel = "New Secure Password";
      passHint = "••••••••";
      confPassLabel = "Confirm New Password";
      confPassHint = "••••••••";
      continueBtn = "CONTINUE";
      updateBtn = "UPDATE PASSWORD";
      successTitle = "Success!";
      successMsg = "Your password has been securely updated. You can now login with your new credentials.";
      successBtn = "BACK TO LOGIN";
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
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // FUNCTION: Manages navigation between Step 1 (Identification) and Step 2 (Reset)
  void _handleButtonClick() {
    FocusScope.of(context).unfocus(); // Close the keyboard

    if (!_stepTwo) {
      // Logic for Step 1: Validating Account Identifier
      final input = _identifierController.text.trim();
      bool isEmailValid = input.contains('@') && input.endsWith('.com');
      bool isPhoneValid = input.length >= 11;

      if (isEmailValid || isPhoneValid) {
        setState(() => _stepTwo = true);
      } else {
        _showError(widget.selectedLanguage == 'Urdu' ? "براہ کرم درست ای میل یا فون نمبر درج کریں!" : "Please enter a valid email or phone number!");
      }
    } else {
      // Logic for Step 2: Validating and updating New Password
      final pass = _newPassController.text;
      final confirm = _confirmPassController.text;

      RegExp specialCharRegExp = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
      bool hasCapital = RegExp(r'^[A-Z]').hasMatch(pass);
      bool hasDigits = RegExp(r'[0-9]').hasMatch(pass);
      bool hasOneSpecial = specialCharRegExp.allMatches(pass).length == 1;

      if (!hasCapital) {
        _showError(widget.selectedLanguage == 'Urdu' ? "پاس ورڈ بڑے حرف سے شروع ہونا چاہیے!" : "Password must start with a Capital letter!");
        return;
      }
      if (!hasDigits || !hasOneSpecial || pass.length < 8) {
        _showError(widget.selectedLanguage == 'Urdu' ? "پاس ورڈ 8 حروف، 1 ہندسہ اور 1 خاص علامت پر مشتمل ہونا چاہیے!" : "Password needs 8+ chars, 1 digit, and 1 special char!");
        return;
      }
      if (pass != confirm) {
        _showError(widget.selectedLanguage == 'Urdu' ? "پاس ورڈ مطابقت نہیں رکھتے!" : "Passwords do not match!");
        return;
      }

      _showFinalSuccess(context); // Triggers the final success dialog
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // BACKGROUND IMAGE: Full screen asset with dark blend
          Positioned.fill(
            child: Image.asset(
              'assets/img.png',
              fit: BoxFit.cover,
              color: Colors.black.withValues(alpha: 0.75),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          // DECORATIVE BLUR: Soft lime-green glow circle
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFC5FF4A).withValues(alpha: 0.1),
              ),
              child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40), child: Container()),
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
                    const SizedBox(height: 10),
                    // BACK BUTTON: Navigates back within steps or screens
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                      onPressed: () {
                        if (_stepTwo) {
                          setState(() => _stepTwo = false);
                        } else {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    const SizedBox(height: 30),
                    // ICON SECTION: Dynamic icon based on current step
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Icon(
                          _stepTwo ? Icons.lock_reset_rounded : Icons.mark_email_read_outlined,
                          color: const Color(0xFFC5FF4A), size: 60,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    // TITLE & SUBTITLE: Updates based on Step 1 or 2
                    Center(
                      child: Column(
                        children: [
                          Text(
                            _stepTwo ? step2Title : step1Title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              _stepTwo ? step2Sub : step1Sub,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white60, fontSize: 15, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 50),

                    // INPUT SECTION: Shows identifier in Step 1, New Pass in Step 2
                    if (!_stepTwo)
                      _buildModernField(
                        label: idLabel,
                        hint: idHint,
                        icon: Icons.person_search_outlined,
                        controller: _identifierController,
                      )
                    else ...[
                      _buildModernField(
                        label: passLabel,
                        hint: passHint,
                        icon: Icons.vpn_key_outlined,
                        controller: _newPassController,
                        isPassword: true,
                      ),
                      const SizedBox(height: 20),
                      _buildModernField(
                        label: confPassLabel,
                        hint: confPassHint,
                        icon: Icons.lock_outline,
                        controller: _confirmPassController,
                        isPassword: true,
                      ),
                    ],

                    const SizedBox(height: 60),

                    // MAIN ACTION BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: _handleButtonClick,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFC5FF4A),
                          foregroundColor: Colors.black,
                          elevation: 10,
                          shadowColor: const Color(0xFFC5FF4A).withValues(alpha: 0.4),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        ),
                        child: Text(
                          _stepTwo ? updateBtn : continueBtn,
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 1),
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
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: TextField(
                controller: controller,
                obscureText: isPassword && !_isPasswordVisible,
                style: const TextStyle(color: Colors.white, fontSize: 16),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(color: Colors.white24, fontSize: 14),
                  prefixIcon: Icon(icon, color: const Color(0xFFC5FF4A), size: 22),
                  suffixIcon: isPassword
                      ? IconButton(
                    icon: Icon(_isPasswordVisible ? Icons.visibility_rounded : Icons.visibility_off_rounded, color: Colors.white38),
                    onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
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

  // DIALOG: Success confirmation modal shown after password reset
  void _showFinalSuccess(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: AlertDialog(
          backgroundColor: const Color(0xFF1B3022),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: BorderSide(color: const Color(0xFFC5FF4A).withValues(alpha: 0.2)),
          ),
          title: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Color(0xFFC5FF4A)),
              const SizedBox(width: 10),
              Text(successTitle, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Text(
            successMsg,
            style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Return to LoginScreen
              },
              child: Text(successBtn, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}