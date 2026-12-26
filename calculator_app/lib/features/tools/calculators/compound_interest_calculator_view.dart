import 'dart:math';
import 'package:flutter/material.dart';

class CompoundInterestCalculatorView extends StatefulWidget {
  const CompoundInterestCalculatorView({super.key});

  @override
  State<CompoundInterestCalculatorView> createState() =>
      _CompoundInterestCalculatorViewState();
}

class _CompoundInterestCalculatorViewState
    extends State<CompoundInterestCalculatorView> {
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  final List<String> frequencyList = [
    "Yearly",
    "Half-Yearly",
    "Quarterly",
    "Monthly",
  ];

  String selectedFrequency = "Yearly";

  double interest = 0;
  double totalAmount = 0;

  int getN() {
    switch (selectedFrequency) {
      case "Yearly":
        return 1;
      case "Half-Yearly":
        return 2;
      case "Quarterly":
        return 4;
      case "Monthly":
        return 12;
      default:
        return 1;
    }
  }

  void calculate() {
    final p = double.tryParse(principalController.text) ?? 0;
    final r = double.tryParse(rateController.text) ?? 0;
    final t = double.tryParse(timeController.text) ?? 0;

    if (p <= 0 || r <= 0 || t <= 0) {
      setState(() {
        interest = 0;
        totalAmount = 0;
      });
      return;
    }

    final n = getN();
    final rate = r / 100;

    final amount = p * pow((1 + (rate / n)), (n * t));
    final ci = amount - p;

    setState(() {
      totalAmount = amount;
      interest = ci;
    });
  }

  void reset() {
    principalController.clear();
    rateController.clear();
    timeController.clear();

    setState(() {
      selectedFrequency = "Yearly";
      interest = 0;
      totalAmount = 0;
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
                "Compound Interest Calculator",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              _inputField(
                controller: principalController,
                label: "Principal Amount (₹)",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: rateController,
                label: "Rate of Interest (%)",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: timeController,
                label: "Time (Years)",
              ),
              const SizedBox(height: 14),

              Text(
                "Compounding Frequency",
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w900,
                  color: Colors.white.withOpacity(0.85),
                ),
              ),
              const SizedBox(height: 8),

              // DROPDOWN (EMI STYLE)
              Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedFrequency,
                    dropdownColor: const Color(0xFF4D6E9D),
                    iconEnabledColor: Colors.white,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                    isExpanded: true,
                    items: frequencyList.map((f) {
                      return DropdownMenuItem(
                        value: f,
                        child: Text(f),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val == null) return;
                      setState(() {
                        selectedFrequency = val;
                        interest = 0;
                        totalAmount = 0;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: calculate,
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

              _resultRow("Interest Earned", "₹ ${format(interest)}"),
              const SizedBox(height: 10),
              _resultRow("Total Amount", "₹ ${format(totalAmount)}"),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  totalAmount == 0
                      ? "Enter values to calculate compound interest."
                      : "Calculated successfully 📈",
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
          fillColor: Colors.transparent, // IMPORTANT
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
