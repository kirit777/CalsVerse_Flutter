import 'dart:math';
import 'package:flutter/material.dart';

class RDCalculatorView extends StatefulWidget {
  const RDCalculatorView({super.key});

  @override
  State<RDCalculatorView> createState() => _RDCalculatorViewState();
}

class _RDCalculatorViewState extends State<RDCalculatorView> {
  final TextEditingController monthlyDepositController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  double totalInvestment = 0;
  double maturityAmount = 0;
  double interestEarned = 0;

  void calculateRD() {
    final p = double.tryParse(monthlyDepositController.text) ?? 0;
    final r = double.tryParse(rateController.text) ?? 0;
    final tYears = double.tryParse(timeController.text) ?? 0;

    if (p <= 0 || r <= 0 || tYears <= 0) {
      setState(() {
        totalInvestment = 0;
        maturityAmount = 0;
        interestEarned = 0;
      });
      return;
    }

    final months = (tYears * 12).round();
    final monthlyRate = (r / 100) / 12;

    final maturity = p *
        (((pow((1 + monthlyRate), months) - 1) / monthlyRate) *
            (1 + monthlyRate));

    final invested = p * months;
    final interest = maturity - invested;

    setState(() {
      totalInvestment = invested;
      maturityAmount = maturity;
      interestEarned = interest;
    });
  }

  void reset() {
    monthlyDepositController.clear();
    rateController.clear();
    timeController.clear();

    setState(() {
      totalInvestment = 0;
      maturityAmount = 0;
      interestEarned = 0;
    });
  }

  String format(double value) {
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
                "RD Calculator",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              _inputField(
                controller: monthlyDepositController,
                label: "Monthly Deposit (₹)",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: rateController,
                label: "Interest Rate (%)",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: timeController,
                label: "Time (Years)",
              ),

              const SizedBox(height: 18),

              // BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: calculateRD,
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

              _resultRow("Total Investment", "₹ ${format(totalInvestment)}"),
              const SizedBox(height: 10),

              _resultRow("Interest Earned", "₹ ${format(interestEarned)}"),
              const SizedBox(height: 10),

              _resultRow("Maturity Amount", "₹ ${format(maturityAmount)}"),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  maturityAmount == 0
                      ? "Enter values to calculate RD maturity."
                      : "RD calculated successfully 🏦",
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
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
        cursorColor: Colors.white,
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
