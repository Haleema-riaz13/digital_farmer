import 'package:flutter/material.dart';
import 'dart:ui'; // Used for Glassmorphism and Blur effects

class FinanceScreen extends StatefulWidget {
  final String selectedLanguage; // Language preference passed from the previous screen
  const FinanceScreen({super.key, this.selectedLanguage = "English"});

  @override
  State<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends State<FinanceScreen> {
  // DATA: Mock transaction history with localized titles
  List<Map<String, dynamic>> transactions = [
    {"title": "Wheat Harvest Sale", "titleUrdu": "گندم کی فصل کی فروخت", "titleRoman": "Gandum ki fasal ki farokht", "amount": 150000, "type": "Income", "date": "Mar 28", "category": "Yield", "icon": Icons.payments_outlined},
    {"title": "DAP Fertilizer", "titleUrdu": "ڈی اے پی کھاد", "titleRoman": "DAP Khaad", "amount": 25000, "type": "Expense", "date": "Mar 25", "category": "Input", "icon": Icons.science_outlined},
    {"title": "Solar Tubewell Repair", "titleUrdu": "سولر ٹیوب ویل کی مرمت", "titleRoman": "Solar Tubewell Repair", "amount": 12000, "type": "Expense", "date": "Mar 20", "category": "Maintenance", "icon": Icons.settings_suggest_outlined},
    {"title": "Cotton Seed Pro", "titleUrdu": "کپاس کے بیج", "titleRoman": "Kapaas ke beej", "amount": 45000, "type": "Expense", "date": "Mar 18", "category": "Seeds", "icon": Icons.eco_outlined},
  ];

  // LOGIC: Calculated properties for financial summary
  double get totalIncome => transactions.where((t) => t['type'] == "Income").fold(0, (sum, item) => sum + item['amount']);
  double get totalExpense => transactions.where((t) => t['type'] == "Expense").fold(0, (sum, item) => sum + item['amount']);
  double get netProfit => totalIncome - totalExpense;

  // UI STRINGS: Variables for localized labels
  late String appBarTitle, netBalanceLabel, incomeLabel, expenseLabel, insightTitle, healthyMsg, highCostMsg, activityLabel, viewAllLabel, newEntryBtn;

  @override
  void initState() {
    super.initState();
    _initializeText(); // Setup text based on language selection on startup
  }

  // LOGIC: Localization handler for Urdu, Roman Urdu, and English
  void _initializeText() {
    if (widget.selectedLanguage == 'Urdu') {
      appBarTitle = "مالیاتی مرکز";
      netBalanceLabel = "کل منافع کا بیلنس";
      incomeLabel = "آمدنی";
      expenseLabel = "اخراجات";
      insightTitle = "سمارٹ بصیرت";
      healthyMsg = "منافع بہتر ہے! بہتر بیجوں میں سرمایہ کاری کریں۔";
      highCostMsg = "اس ماہ اخراجات زیادہ ہیں۔ ایندھن کی بچت چیک کریں۔";
      activityLabel = "حالیہ سرگرمی";
      viewAllLabel = "تمام دیکھیں";
      newEntryBtn = "نیا اندراج";
    } else if (widget.selectedLanguage == 'Roman Urdu') {
      appBarTitle = "FINANCE HUB";
      netBalanceLabel = "NET PROFIT BALANCE";
      incomeLabel = "AAMDANI";
      expenseLabel = "KHARCHA";
      insightTitle = "SMART INSIGHT";
      healthyMsg = "Profit healthy hai! Behtar seeds mein invest karein.";
      highCostMsg = "Is mah kharche zyada hain. Fuel efficiency check karein.";
      activityLabel = "HALIYA ACTIVITY";
      viewAllLabel = "SAB DEKHEIN";
      newEntryBtn = "NAYA INDRAJ";
    } else {
      appBarTitle = "FINANCE HUB";
      netBalanceLabel = "NET PROFIT BALANCE";
      incomeLabel = "INCOME";
      expenseLabel = "EXPENSES";
      insightTitle = "SMART INSIGHT";
      healthyMsg = "Profit is healthy! Consider investing in better seeds.";
      highCostMsg = "Input costs are high this month. Check fuel efficiency.";
      activityLabel = "RECENT ACTIVITY";
      viewAllLabel = "VIEW ALL";
      newEntryBtn = "NEW ENTRY";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E0A),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // BACKGROUND DECORATION: Soft green glow for visual depth
          Positioned(
            top: 50,
            left: -50,
            child: _buildBlurCircle(const Color(0xFF1B5E20).withValues(alpha: 0.1)),
          ),
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(0, 120, 0, 0),
            child: Column(
              children: [
                _buildModernDashboard(), // Main balance display
                const SizedBox(height: 30),
                _buildModernQuickAnalysis(), // AI-driven insight strip
                const SizedBox(height: 30),
                _buildModernTransactionHeader(), // Section header for activity
                _buildModernTransactionList(), // Scrollable transaction items
                const SizedBox(height: 180),
              ],
            ),
          ),
          _buildCustomAppBar(), // Sticky glassmorphism AppBar
        ],
      ),
      // FLOATING ACTION BUTTON: Primary trigger to add new financial records
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 90),
        child: FloatingActionButton.extended(
          onPressed: () => _showAddTransactionDialog(),
          backgroundColor: const Color(0xFFC5FF4A),
          elevation: 10,
          label: Text(newEntryBtn,
              style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1, color: Colors.black)),
          icon: const Icon(Icons.add_chart_rounded, color: Colors.black),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // WIDGET: Custom Glassmorphism AppBar with blur effect
  Widget _buildCustomAppBar() {
    return Positioned(
      top: 0, left: 0, right: 0,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AppBar(
            title: Text(appBarTitle,
                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 2)),
            backgroundColor: Colors.black.withValues(alpha: 0.2),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            actions: [
              IconButton(icon: const Icon(Icons.picture_as_pdf_outlined, color: Color(0xFFC5FF4A)), onPressed: () {})
            ],
          ),
        ),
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

  // WIDGET: Main Dashboard showing Net Balance and Income/Expense cards
  Widget _buildModernDashboard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          Text(netBalanceLabel,
              style: const TextStyle(color: Colors.white38, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(
            "Rs. ${netProfit.toStringAsFixed(0)}",
            style: const TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              _buildModernFlowCard(incomeLabel, totalIncome, const Color(0xFFC5FF4A), Icons.arrow_downward_rounded),
              const SizedBox(width: 15),
              _buildModernFlowCard(expenseLabel, totalExpense, Colors.redAccent, Icons.arrow_upward_rounded),
            ],
          ),
        ],
      ),
    );
  }

  // HELPER: Reusable card for Income or Expense metrics
  Widget _buildModernFlowCard(String label, double amount, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF161D16),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(height: 15),
            Text(label, style: const TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 4),
            Text("Rs. ${amount.toStringAsFixed(0)}",
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  // WIDGET: AI Analysis strip that highlights financial status
  Widget _buildModernQuickAnalysis() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFC5FF4A).withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: const Color(0xFFC5FF4A).withValues(alpha: 0.1)),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_graph_rounded, color: Color(0xFFC5FF4A), size: 28),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(insightTitle, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1)),
                      const SizedBox(height: 4),
                      Text(
                        netProfit > 50000 ? healthyMsg : highCostMsg,
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 13, height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // HELPER: Section header for the transaction list
  Widget _buildModernTransactionHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(activityLabel,
              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 2, color: Colors.white38)),
          TextButton(
            onPressed: () {},
            child: Text(viewAllLabel, style: const TextStyle(color: Color(0xFFC5FF4A), fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  // WIDGET: Specialized list item for each financial transaction
  Widget _buildModernTransactionList() {
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final item = transactions[index];
        bool isIncome = item['type'] == "Income";

        // Logic for localized title selection
        String displayTitle = item['title'];
        if(widget.selectedLanguage == 'Urdu') displayTitle = item['titleUrdu'];
        else if(widget.selectedLanguage == 'Roman Urdu') displayTitle = item['titleRoman'];

        return Container(
          margin: const EdgeInsets.fromLTRB(25, 0, 25, 15),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF161D16),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.white.withValues(alpha: 0.03)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: isIncome ? const Color(0xFFC5FF4A).withValues(alpha: 0.1) : Colors.redAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Icon(item['icon'], color: isIncome ? const Color(0xFFC5FF4A) : Colors.redAccent, size: 24),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(displayTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text("${item['date']} • ${item['category']}", style: const TextStyle(color: Colors.white24, fontSize: 11)),
                  ],
                ),
              ),
              Text(
                "${isIncome ? '+' : '-'} Rs. ${item['amount']}",
                style: TextStyle(color: isIncome ? const Color(0xFFC5FF4A) : Colors.redAccent, fontWeight: FontWeight.w900, fontSize: 15),
              ),
            ],
          ),
        );
      },
    );
  }

  // MODAL: Bottom sheet for entering new income or expense data
  void _showAddTransactionDialog() {
    String dialogTitle = widget.selectedLanguage == 'Urdu' ? "اندراج کریں" : "ADD TRANSACTION";
    String amountLabel = widget.selectedLanguage == 'Urdu' ? "رقم (روپے)" : "Amount (Rs.)";
    String detailLabel = widget.selectedLanguage == 'Urdu' ? "تفصیل" : "Transaction Detail";

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 30, right: 30, top: 25),
        decoration: const BoxDecoration(
          color: Color(0xFF0E140E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 30),
            Text(dialogTitle, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 2, color: Colors.white)),
            const SizedBox(height: 30),
            _buildModernInputField(Icons.account_balance_wallet_rounded, amountLabel, TextInputType.number),
            const SizedBox(height: 15),
            _buildModernInputField(Icons.description_rounded, detailLabel, TextInputType.text),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(child: _buildModernActionBtn(incomeLabel, const Color(0xFFC5FF4A), true)),
                const SizedBox(width: 15),
                Expanded(child: _buildModernActionBtn(expenseLabel, Colors.redAccent, false)),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // HELPER: Builds a styled input field for the transaction modal
  Widget _buildModernInputField(IconData icon, String label, TextInputType type) {
    return TextField(
      keyboardType: type,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFFC5FF4A), size: 20),
        labelText: label,
        labelStyle: const TextStyle(fontSize: 13, color: Colors.white38),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.05),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
      ),
    );
  }

  // HELPER: Builds the action buttons (Income/Expense) for the modal
  Widget _buildModernActionBtn(String label, Color color, bool isIncome) {
    return ElevatedButton(
      onPressed: () => Navigator.pop(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: isIncome ? color : Colors.transparent,
        foregroundColor: isIncome ? Colors.black : color,
        side: isIncome ? BorderSide.none : BorderSide(color: color),
        padding: const EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 0,
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
    );
  }
}