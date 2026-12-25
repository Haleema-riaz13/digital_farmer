import 'package:flutter/material.dart';
import 'dart:ui';

class RecommendationsScreen extends StatefulWidget {
  final String selectedLanguage;

  const RecommendationsScreen({super.key, this.selectedLanguage = 'English'});

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  // Controllers for managing chat input and scrolling behavior
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // ✅ Data structure to store and display the AI chat history
  final List<Map<String, dynamic>> _messages = [];

  // Variables for localized UI text
  late String appBarTitle, mainAdvice, priorityLabel, soilCond, tempCond, cropCond, disclaimerText, chatHint;

  @override
  void initState() {
    super.initState();
    _initializeLanguage(); // Setup text based on user language on startup
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English strings
  void _initializeLanguage() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "مصنوعی ذہانت کی بصیرت";
      mainAdvice = "آج آبپاشی کی ضرورت ہے";
      priorityLabel = "اہم ہدایات";
      soilCond = "خشک مٹی";
      tempCond = "32°C درجہ حرارت";
      cropCond = "گندم";
      disclaimerText = "AI سفارش: حتمی فیصلہ کسان کے اپنے تجربے پر منحصر ہے۔";
      chatHint = "اپنی فصلوں کے بارے میں پوچھیں...";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "AI INSIGHTS";
      mainAdvice = "Aaj irrigation ki zaroorat hai";
      priorityLabel = "PRIORITY GUIDELINES";
      soilCond = "Khushk Mitti";
      tempCond = "32°C Temp";
      cropCond = "Gandum";
      disclaimerText = "AI Mashwara: Aakhri faisla kisan ke apne tajurbe par hai.";
      chatHint = "AI se fasal ke bare mein poochein...";
    } else {
      // Default English
      appBarTitle = "AI INSIGHTS";
      mainAdvice = "Irrigation Required Today";
      priorityLabel = "PRIORITY GUIDELINES";
      soilCond = "Dry Soil";
      tempCond = "32°C Temp";
      cropCond = "Wheat";
      disclaimerText = "AI Recommendation: The final decision rests with the farmer's judgment.";
      chatHint = "Ask AI about your crops...";
    }
  }

  // LOGIC: Automatically scrolls the chat to the latest message
  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // FUNCTION: Processes user input and simulates an AI response
  void _handleSendMessage() {
    if (_chatController.text.isEmpty) return;

    setState(() {
      _messages.add({"text": _chatController.text, "isMe": true});
      String userQuestion = _chatController.text;
      _chatController.clear();

      // Simulate a network delay for the AI "thinking" process
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            _messages.add({
              "text": widget.selectedLanguage == 'Urdu'
                  ? "آپ کے سوال '$userQuestion' کے مطابق، ڈیجیٹل فارمر AI مٹی کی نمی برقرار رکھنے کا مشورہ دیتا ہے۔"
                  : "Aapke sawal '$userQuestion' ke mutabiq, AI mitti ki nami check karne ka mashwara deta hai.",
              "isMe": false
            });
          });
          _scrollToBottom();
        }
      });
    });
    _scrollToBottom();
  }

  // HELPER: Shows a detailed explanation popup when an advice item is tapped
  void _showDetailPopup(String title, String tag, String icon) {
    showDialog(
      context: context,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: AlertDialog(
          backgroundColor: const Color(0xFF161D16).withValues(alpha: 0.9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: BorderSide(color: const Color(0xFFC5FF4A).withValues(alpha: 0.2)),
          ),
          title: Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 10),
              Text(tag, style: const TextStyle(color: Color(0xFFC5FF4A), fontSize: 14, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Text(
            "$title\n\nDigital Farmer AI suggests following the standard protocol for $tag to ensure maximum yield in your region.",
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK", style: TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
          // BACKGROUND DECORATION: A soft blurred glow for depth
          Positioned(
            top: 100,
            left: -50,
            child: _buildBlurCircle(const Color(0xFF1B5E20).withValues(alpha: 0.15)),
          ),
          Column(
            children: [
              // MAIN CONTENT SCROLL VIEW: Houses the dashboard and chat history
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(0, 120, 0, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildModernMainAdviceCard(mainAdvice, soilCond, tempCond, cropCond),

                      // DISPLAY LOGIC: Renders chat bubbles only if messages exist
                      if (_messages.isNotEmpty) ...[
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                          child: Divider(color: Colors.white10),
                        ),
                        ..._messages.map((msg) => _buildChatBubble(msg['text'], msg['isMe'])),
                      ],

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                        child: Text(priorityLabel, style: const TextStyle(color: Color(0xFFC5FF4A), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2)),
                      ),
                      _buildModernAdviceList(), // List of actionable agricultural tips
                      _buildModernDisclaimer(disclaimerText), // Important legal/safety note
                    ],
                  ),
                ),
              ),
              // CHAT INPUT UI: Sticky box at the bottom of the screen
              _buildModernChatBox(),
            ],
          ),
        ],
      ),
    );
  }

  // WIDGET: Individual Chat Bubble component
  Widget _buildChatBubble(String text, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFFC5FF4A).withValues(alpha: 0.1) : const Color(0xFF161D16),
          borderRadius: BorderRadius.circular(20).copyWith(
            bottomRight: isMe ? const Radius.circular(0) : const Radius.circular(20),
            bottomLeft: isMe ? const Radius.circular(20) : const Radius.circular(0),
          ),
          border: Border.all(color: isMe ? const Color(0xFFC5FF4A).withValues(alpha: 0.3) : Colors.white10),
        ),
        child: Text(
          text,
          style: TextStyle(color: isMe ? const Color(0xFFC5FF4A) : Colors.white, fontSize: 14),
        ),
      ),
    );
  }

  // HELPER: Creates the soft background glow circles
  Widget _buildBlurCircle(Color color) {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 90, sigmaY: 90), child: Container()),
    );
  }

  // WIDGET: Top Highlight Card for core daily recommendation
  Widget _buildModernMainAdviceCard(String advice, String soil, String temp, String crop) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1B5E20), Color(0xFF0A0E0A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: const Color(0xFFC5FF4A).withValues(alpha: 0.1), shape: BoxShape.circle),
            child: const Icon(Icons.wb_sunny_rounded, color: Color(0xFFC5FF4A), size: 40),
          ),
          const SizedBox(height: 20),
          Text(advice, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildModernConditionInfo(Icons.opacity_rounded, soil, Colors.blueAccent),
              _buildModernConditionInfo(Icons.thermostat_rounded, temp, Colors.orangeAccent),
              _buildModernConditionInfo(Icons.eco_rounded, crop, const Color(0xFFC5FF4A)),
            ],
          ),
        ],
      ),
    );
  }

  // HELPER: Small metric display within the main card
  Widget _buildModernConditionInfo(IconData icon, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color.withValues(alpha: 0.8), size: 22),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 11, fontWeight: FontWeight.bold)),
      ],
    );
  }

  // WIDGET: List of actionable agricultural tasks/advice
  Widget _buildModernAdviceList() {
    List<Map<String, String>> adviceItems;
    if (widget.selectedLanguage == 'Urdu') {
      adviceItems = [
        {"title": "کھاد ڈالنے کا بہترین وقت", "icon": "🧪", "tag": "ان پٹ"},
        {"title": "تجویز کردہ کیڑے مار ادویات استعمال کریں", "icon": "🛡️", "tag": "حفاظت"},
        {"title": "اگلی فصل کے چکر کی تیاری کریں", "icon": "🚜", "tag": "منصوبہ"},
        {"title": "پانی کے ٹینک دوبارہ بھریں", "icon": "🚰", "tag": "سپلائی"},
      ];
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      adviceItems = [
        {"title": "Khaad dalne ka sahi waqt", "icon": "🧪", "tag": "INPUT"},
        {"title": "Sifarish shuda pesticides lagayein", "icon": "🛡️", "tag": "SAFETY"},
        {"title": "Agli fasal ke liye tayari karein", "icon": "🚜", "tag": "PLAN"},
        {"title": "Pani ke tank refill karein", "icon": "🚰", "tag": "SUPPLY"},
      ];
    } else {
      adviceItems = [
        {"title": "Optimal time for fertilization", "icon": "🧪", "tag": "INPUT"},
        {"title": "Apply recommended pesticides", "icon": "🛡️", "tag": "SAFETY"},
        {"title": "Prepare for next crop cycle", "icon": "🚜", "tag": "PLAN"},
        {"title": "Refill water storage tanks", "icon": "🚰", "tag": "SUPPLY"},
      ];
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: adviceItems.length,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () => _showDetailPopup(adviceItems[index]['title']!, adviceItems[index]['tag']!, adviceItems[index]['icon']!),
          child: Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF161D16),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withValues(alpha: 0.02)),
            ),
            child: Row(
              children: [
                Text(adviceItems[index]['icon']!, style: const TextStyle(fontSize: 22)),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(adviceItems[index]['tag']!, style: const TextStyle(color: Color(0xFFC5FF4A), fontSize: 9, fontWeight: FontWeight.bold)),
                      Text(adviceItems[index]['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white10, size: 14),
              ],
            ),
          ),
        );
      },
    );
  }

  // WIDGET: Safety disclaimer display
  Widget _buildModernDisclaimer(String disclaimer) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.orangeAccent.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.orangeAccent.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline_rounded, color: Colors.orangeAccent, size: 20),
            const SizedBox(width: 15),
            Expanded(child: Text(disclaimer, style: TextStyle(color: Colors.orangeAccent.withValues(alpha: 0.7), fontSize: 12, fontStyle: FontStyle.italic))),
          ],
        ),
      ),
    );
  }

  // WIDGET: Interactive Chat Box for AI Q&A
  Widget _buildModernChatBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: const BoxDecoration(color: Color(0xFF0A0E0A)),
      child: SafeArea(
        top: false,
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFF161D16),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              const Icon(Icons.psychology_rounded, color: Color(0xFFC5FF4A), size: 24),
              const SizedBox(width: 15),
              Expanded(
                child: TextField(
                  controller: _chatController,
                  onSubmitted: (_) => _handleSendMessage(), // Allows sending via the keyboard 'done' key
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                      hintText: chatHint,
                      hintStyle: const TextStyle(color: Colors.white24),
                      border: InputBorder.none
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send_rounded, color: Color(0xFFC5FF4A)),
                onPressed: _handleSendMessage, // Button send action
              ),
            ],
          ),
        ),
      ),
    );
  }
}