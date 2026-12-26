import 'dart:math';
import 'package:flutter/material.dart';

class SIPCalculatorView extends StatefulWidget {
  const SIPCalculatorView({super.key});

  @override
  State<SIPCalculatorView> createState() => _SIPCalculatorViewState();
}

class _SIPCalculatorViewState extends State<SIPCalculatorView> {
  final TextEditingController monthlyController = TextEditingController();
  final TextEditingController returnController = TextEditingController();
  final TextEditingController yearsController = TextEditingController();

  double totalInvested = 0;
  double finalValue = 0;
  double wealthGained = 0;

  void calculateSIP() {
    final monthlyInvestment = double.tryParse(monthlyController.text) ?? 0;
    final annualReturn = double.tryParse(returnController.text) ?? 0;
    final years = double.tryParse(yearsController.text) ?? 0;

    if (monthlyInvestment <= 0 || annualReturn <= 0 || years <= 0) {
      setState(() {
        totalInvested = 0;
        finalValue = 0;
        wealthGained = 0;
      });
      return;
    }

    final months = years * 12;
    final monthlyRate = (annualReturn / 12) / 100;

    final futureValue = monthlyInvestment *
        ((pow((1 + monthlyRate), months) - 1) / monthlyRate) *
        (1 + monthlyRate);

    final invested = monthlyInvestment * months;
    final gained = futureValue - invested;

    setState(() {
      totalInvested = invested;
      finalValue = futureValue;
      wealthGained = gained;
    });
  }

  void reset() {
    monthlyController.clear();
    returnController.clear();
    yearsController.clear();

    setState(() {
      totalInvested = 0;
      finalValue = 0;
      wealthGained = 0;
    });
  }

  String formatMoney(double value) {
    if (value == 0) return "0";
    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // INPUT CARD (EMI STYLE)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF7E8EA4),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Investment Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              _inputField(
                controller: monthlyController,
                label: "Monthly Investment",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: returnController,
                label: "Expected Return (%)",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: yearsController,
                label: "Time Period (Years)",
              ),

              const SizedBox(height: 18),

              // BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: calculateSIP,
                      child: Container(
                        height: 54,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Center(
                          child: Text(
                            "Calculate",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: GestureDetector(
                      onTap: reset,
                      child: Container(
                        height: 54,
                        decoration: BoxDecoration(
                          color: const Color(0xFF0B1A2C),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Center(
                          child: Text(
                            "Reset",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // RESULT CARD (EMI STYLE)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF7E8EA4),
            borderRadius: BorderRadius.circular(22),
          ),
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
              const SizedBox(height: 14),

              _resultRow("Total Invested", "₹ ${formatMoney(totalInvested)}"),
              const SizedBox(height: 10),
              _resultRow("Wealth Gained", "₹ ${formatMoney(wealthGained)}"),
              const SizedBox(height: 10),
              _resultRow("Final Value", "₹ ${formatMoney(finalValue)}"),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  finalValue == 0
                      ? "Enter values to calculate SIP return."
                      : "SIP calculated successfully 📈",
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // EMI STYLE INPUT FIELD
  Widget _inputField({
    required TextEditingController controller,
    required String label,
  }) {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF4D6E9D),
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        cursorColor: Colors.white,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.transparent,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          hintText: label,
          hintStyle: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: Colors.white.withOpacity(0.75),
          ),
        ),
      ),
    );
  }

  // EMI STYLE RESULT ROW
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
            fontSize: 13,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
