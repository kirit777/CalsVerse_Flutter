import 'package:flutter/material.dart';

class PercentageCalculatorView extends StatefulWidget {
  const PercentageCalculatorView({super.key});

  @override
  State<PercentageCalculatorView> createState() =>
      _PercentageCalculatorViewState();
}

class _PercentageCalculatorViewState extends State<PercentageCalculatorView> {
  int selectedMode = 0;

  final TextEditingController valueA = TextEditingController();
  final TextEditingController valueB = TextEditingController();

  double result = 0;
  String resultLabel = "-";

  void _onModeChange(int mode) {
    setState(() {
      selectedMode = mode;
      valueA.clear();
      valueB.clear();
      result = 0;
      resultLabel = "-";
    });
  }

  void calculate() {
    final a = double.tryParse(valueA.text) ?? 0;
    final b = double.tryParse(valueB.text) ?? 0;

    if (a <= 0 || b <= 0) {
      setState(() {
        result = 0;
        resultLabel = "Enter valid values";
      });
      return;
    }

    if (selectedMode == 0) {
      final calc = (a / 100) * b;
      setState(() {
        resultLabel = "$a% of $b";
        result = calc;
      });
    } else if (selectedMode == 1) {
      final calc = ((b - a) / a) * 100;
      setState(() {
        resultLabel = calc >= 0 ? "Increase %" : "Decrease %";
        result = calc.abs();
      });
    } else {
      final calc = ((b - a).abs() / ((a + b) / 2)) * 100;
      setState(() {
        resultLabel = "Difference %";
        result = calc;
      });
    }
  }

  void reset() {
    valueA.clear();
    valueB.clear();
    setState(() {
      result = 0;
      resultLabel = "-";
      selectedMode = 0;
    });
  }

  String format(double value) {
    if (value == 0) return "0";
    return value.toStringAsFixed(2);
  }

  String get formulaText {
    if (selectedMode == 0) return "Formula: (X / 100) × Y";
    if (selectedMode == 1) return "Formula: ((New - Old) / Old) × 100";
    return "Formula: |A - B| / ((A + B)/2) × 100";
  }

  String get labelA {
    if (selectedMode == 0) return "Percentage (X)";
    if (selectedMode == 1) return "Old Value";
    return "Value A";
  }

  String get labelB {
    if (selectedMode == 0) return "Number (Y)";
    if (selectedMode == 1) return "New Value";
    return "Value B";
  }

  String get resultValue {
    if (resultLabel == "-" || resultLabel == "Enter valid values") return "-";

    if (selectedMode == 0) {
      return format(result);
    } else {
      return "${format(result)}%";
    }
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
                "Percentage Calculator",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              // MODE BUTTONS
              Row(
                children: [
                  Expanded(
                    child: _modeButton(
                      title: "X% of Y",
                      active: selectedMode == 0,
                      onTap: () => _onModeChange(0),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _modeButton(
                      title: "Change %",
                      active: selectedMode == 1,
                      onTap: () => _onModeChange(1),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _modeButton(
                      title: "Difference",
                      active: selectedMode == 2,
                      onTap: () => _onModeChange(2),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // FORMULA BOX (EMI STYLE)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  formulaText,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              _inputField(controller: valueA, label: labelA),
              const SizedBox(height: 14),
              _inputField(controller: valueB, label: labelB),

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

              _resultRow("Type", resultLabel),
              const SizedBox(height: 10),
              _resultRow("Value", resultValue),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  resultLabel == "-" || resultLabel == "Enter valid values"
                      ? "Select mode and enter values to calculate."
                      : "Calculated successfully 🎯",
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

  // EMI STYLE MODE BUTTON
  Widget _modeButton({
    required String title,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 50,
        decoration: BoxDecoration(
          color: active ? Colors.white : const Color(0xFF4D6E9D),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 12,
              color: active ? Colors.black : Colors.white.withOpacity(0.85),
            ),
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
