import 'package:flutter/material.dart';

class BMICalculatorView extends StatefulWidget {
  const BMICalculatorView({super.key});

  @override
  State<BMICalculatorView> createState() => _BMICalculatorViewState();
}

class _BMICalculatorViewState extends State<BMICalculatorView> {
  final TextEditingController ageController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  bool isCmMode = true;
  bool isKgMode = true;

  String gender = "Male";

  double bmi = 0;
  String category = "-";

  void calculateBMI() {
    final age = int.tryParse(ageController.text) ?? 0;
    double height = double.tryParse(heightController.text) ?? 0;
    double weight = double.tryParse(weightController.text) ?? 0;

    if (age <= 0 || height <= 0 || weight <= 0) {
      setState(() {
        bmi = 0;
        category = "-";
      });
      return;
    }

    // height conversion
    if (!isCmMode) {
      height = height * 30.48; // ft to cm
    }

    // weight conversion
    if (!isKgMode) {
      weight = weight * 0.453592; // lb to kg
    }

    final heightMeters = height / 100;
    final bmiValue = weight / (heightMeters * heightMeters);

    String cat = "Normal";

    if (bmiValue < 18.5) {
      cat = "Underweight";
    } else if (bmiValue >= 18.5 && bmiValue < 25) {
      cat = "Normal";
    } else if (bmiValue >= 25 && bmiValue < 30) {
      cat = "Overweight";
    } else {
      cat = "Obese";
    }

    setState(() {
      bmi = bmiValue;
      category = cat;
    });
  }

  void reset() {
    ageController.clear();
    heightController.clear();
    weightController.clear();

    setState(() {
      bmi = 0;
      category = "-";
      gender = "Male";
      isCmMode = true;
      isKgMode = true;
    });
  }

  String formatBMI(double value) {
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
                "Body Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              // AGE FIELD
              _inputField(
                controller: ageController,
                label: "Age",
              ),

              const SizedBox(height: 14),

              // GENDER BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: _genderButton("Male", Icons.male_rounded),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _genderButton("Female", Icons.female_rounded),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // HEIGHT + SWITCH
              Row(
                children: [
                  Expanded(
                    child: _inputField(
                      controller: heightController,
                      label: isCmMode ? "Height (cm)" : "Height (ft)",
                    ),
                  ),
                  const SizedBox(width: 12),
                  _unitSwitch(
                    left: "CM",
                    right: "FT",
                    isLeftActive: isCmMode,
                    onLeftTap: () => setState(() => isCmMode = true),
                    onRightTap: () => setState(() => isCmMode = false),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // WEIGHT + SWITCH
              Row(
                children: [
                  Expanded(
                    child: _inputField(
                      controller: weightController,
                      label: isKgMode ? "Weight (kg)" : "Weight (lb)",
                    ),
                  ),
                  const SizedBox(width: 12),
                  _unitSwitch(
                    left: "KG",
                    right: "LB",
                    isLeftActive: isKgMode,
                    onLeftTap: () => setState(() => isKgMode = true),
                    onRightTap: () => setState(() => isKgMode = false),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // BUTTONS
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: calculateBMI,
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

              _resultRow("Gender", gender),
              const SizedBox(height: 10),
              _resultRow("Age", ageController.text.isEmpty ? "-" : ageController.text),
              const SizedBox(height: 10),
              _resultRow("BMI", formatBMI(bmi)),
              const SizedBox(height: 10),
              _resultRow("Category", category),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  "Healthy BMI Range: 18.5 - 24.9",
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
      color: const Color(0xFF4D6E9D), // container bg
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
        fillColor: Colors.transparent, // ✅ important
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


  // EMI STYLE GENDER BUTTON
  Widget _genderButton(String value, IconData icon) {
    final bool active = gender == value;

    return GestureDetector(
      onTap: () => setState(() => gender = value),
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: active ? const Color(0xFF4D6E9D) : const Color(0xFF6F8096),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20,
              color: Colors.white.withOpacity(active ? 1 : 0.75),
            ),
            const SizedBox(width: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w900,
                color: Colors.white.withOpacity(active ? 1 : 0.75),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // EMI STYLE UNIT SWITCH
  Widget _unitSwitch({
    required String left,
    required String right,
    required bool isLeftActive,
    required VoidCallback onLeftTap,
    required VoidCallback onRightTap,
  }) {
    return Container(
      height: 54,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF4D6E9D),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          _unitButton(left, isLeftActive, onLeftTap),
          _unitButton(right, !isLeftActive, onRightTap),
        ],
      ),
    );
  }

  Widget _unitButton(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.white.withOpacity(0.20) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w900,
            color: Colors.white.withOpacity(active ? 1 : 0.75),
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
