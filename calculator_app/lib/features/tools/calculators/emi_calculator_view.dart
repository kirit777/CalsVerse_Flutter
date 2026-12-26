import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class EMICalculatorView extends StatefulWidget {
  const EMICalculatorView({super.key});

  @override
  State<EMICalculatorView> createState() => _EMICalculatorViewState();
}

class _EMICalculatorViewState extends State<EMICalculatorView> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController interestController = TextEditingController();
  final TextEditingController tenureController = TextEditingController();

  bool isYearMode = true;

  double emi = 0;
  double totalPayable = 0;
  double totalInterest = 0;

  void calculateEMI() {
    final principal = double.tryParse(amountController.text) ?? 0;
    final annualRate = double.tryParse(interestController.text) ?? 0;
    final tenureValue = double.tryParse(tenureController.text) ?? 0;

    if (principal <= 0 || annualRate <= 0 || tenureValue <= 0) {
      setState(() {
        emi = 0;
        totalPayable = 0;
        totalInterest = 0;
      });
      return;
    }

    final months = isYearMode ? tenureValue * 12 : tenureValue;
    final monthlyRate = (annualRate / 12) / 100;

    final powValue = pow((1 + monthlyRate), months);
    final emiValue = (principal * monthlyRate * powValue) / (powValue - 1);

    final total = emiValue * months;
    final interest = total - principal;

    setState(() {
      emi = emiValue;
      totalPayable = total;
      totalInterest = interest;
    });
  }

  void reset() {
    amountController.clear();
    interestController.clear();
    tenureController.clear();

    setState(() {
      emi = 0;
      totalPayable = 0;
      totalInterest = 0;
    });
  }

  String formatMoney(double value) {
    if (value == 0) return "0";
    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          // LOAN DETAILS CARD
          _mainCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Loan Details",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 18),

                _inputField(
                  controller: amountController,
                  label: "Loan Amount",
                ),
                const SizedBox(height: 14),

                _inputField(
                  controller: interestController,
                  label: "Interest Rate (%)",
                ),
                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: _inputField(
                        controller: tenureController,
                        label: "Tenure (${isYearMode ? "Years" : "Months"})",
                      ),
                    ),
                    const SizedBox(width: 12),

                    _toggleContainer(),
                  ],
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    Expanded(
                      child: _whiteButton(
                        title: "Calculate",
                        onTap: calculateEMI,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _darkButton(
                        title: "Reset",
                        onTap: reset,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // RESULT CARD
          _mainCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Result",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),

                _resultRow("Monthly EMI", "₹ ${formatMoney(emi)}"),
                const SizedBox(height: 10),
                _resultRow("Total interest", "₹ ${formatMoney(totalInterest)}"),
                const SizedBox(height: 10),
                _resultRow("Total Payable", "₹ ${formatMoney(totalPayable)}"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- CARD STYLE ----------------
  Widget _mainCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF7A869A), // same gray like image
        borderRadius: BorderRadius.circular(22),
      ),
      child: child,
    );
  }

  // ---------------- INPUT FIELD STYLE ----------------
Widget _inputField({
  required TextEditingController controller,
  required String label,
}) {
  const Color fieldBg = Color(0xFF4D6E9D);

  return Container(
    height: 54,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: fieldBg,
      borderRadius: BorderRadius.circular(18),
    ),
    child: TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w800,
        color: Colors.white,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: fieldBg,
        hintText: label,
        hintStyle: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: Colors.white.withOpacity(0.75),
        ),

        // ✅ Remove all borders
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,

        // Optional: remove padding
        contentPadding: EdgeInsets.zero,
      ),
    ),
  );
}


  // ---------------- TOGGLE ----------------
  Widget _toggleContainer() {
    return Container(
      height: 54,
      width: 96,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF4D6E9D),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: _toggleButton("Y", isYearMode, () {
              setState(() => isYearMode = true);
            }),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _toggleButton("M", !isYearMode, () {
              setState(() => isYearMode = false);
            }),
          ),
        ],
      ),
    );
  }

  Widget _toggleButton(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: active ? Colors.white.withOpacity(0.20) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: Colors.white.withOpacity(active ? 1 : 0.65),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- BUTTONS ----------------
  Widget _whiteButton({required String title, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _darkButton({required String title, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: const Color(0xFF0E1B2E), // dark button like image
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- RESULT ROW ----------------
  Widget _resultRow(String title, String value) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.white.withOpacity(0.75),
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
