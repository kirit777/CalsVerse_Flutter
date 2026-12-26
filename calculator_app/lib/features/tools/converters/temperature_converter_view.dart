import 'package:flutter/material.dart';

class TemperatureConverterView extends StatefulWidget {
  const TemperatureConverterView({super.key});

  @override
  State<TemperatureConverterView> createState() =>
      _TemperatureConverterViewState();
}

class _TemperatureConverterViewState extends State<TemperatureConverterView> {
  final TextEditingController inputController = TextEditingController();

  final List<String> units = [
    "Celsius (°C)",
    "Fahrenheit (°F)",
    "Kelvin (K)",
  ];

  String fromUnit = "Celsius (°C)";
  String toUnit = "Fahrenheit (°F)";

  double outputValue = 0;

  List<String> get filteredToUnits => units.where((u) => u != fromUnit).toList();
  List<String> get filteredFromUnits =>
      units.where((u) => u != toUnit).toList();

  void convert() {
    final input = double.tryParse(inputController.text) ?? 0;

    double celsius;

    if (fromUnit == "Celsius (°C)") {
      celsius = input;
    } else if (fromUnit == "Fahrenheit (°F)") {
      celsius = (input - 32) * 5 / 9;
    } else {
      celsius = input - 273.15;
    }

    double result;

    if (toUnit == "Celsius (°C)") {
      result = celsius;
    } else if (toUnit == "Fahrenheit (°F)") {
      result = (celsius * 9 / 5) + 32;
    } else {
      result = celsius + 273.15;
    }

    setState(() {
      outputValue = result;
    });
  }

  void swapUnits() {
    setState(() {
      final temp = fromUnit;
      fromUnit = toUnit;
      toUnit = temp;
    });

    convert();
  }

  void reset() {
    inputController.clear();
    setState(() {
      outputValue = 0;
      fromUnit = "Celsius (°C)";
      toUnit = "Fahrenheit (°F)";
    });
  }

  String format(double value) {
    if (value == 0) return "0";
    return value
        .toStringAsFixed(6)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  @override
  Widget build(BuildContext context) {
    if (fromUnit == toUnit) {
      toUnit = filteredToUnits.first;
    }

    return Column(
      children: [
        // INPUT CARD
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
                "Temperature Converter",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              // INPUT FIELD
              _inputField(
                controller: inputController,
                label: "Enter Value",
                onChanged: (_) => convert(),
              ),

              const SizedBox(height: 16),

              // FROM / TO
              Row(
                children: [
                  Expanded(
                    child: _unitDropdown(
                      label: "From",
                      selected: fromUnit,
                      list: filteredFromUnits,
                      onChanged: (val) {
                        setState(() {
                          fromUnit = val;
                          if (fromUnit == toUnit) {
                            toUnit = filteredToUnits.first;
                          }
                        });
                        convert();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),

                  GestureDetector(
                    onTap: swapUnits,
                    child: Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF4D6E9D),
                        border: Border.all(
                          color: const Color(0xFF2FCBFF).withOpacity(0.7),
                          width: 1.3,
                        ),
                      ),
                      child: const Icon(
                        Icons.swap_horiz_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _unitDropdown(
                      label: "To",
                      selected: toUnit,
                      list: filteredToUnits,
                      onChanged: (val) {
                        setState(() {
                          toUnit = val;
                          if (fromUnit == toUnit) {
                            fromUnit = filteredFromUnits.first;
                          }
                        });
                        convert();
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // BUTTONS
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: convert,
                      child: Container(
                        height: 54,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Center(
                          child: Text(
                            "Convert",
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

        // RESULT CARD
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

              _resultRow("Converted Value", format(outputValue)),
              const SizedBox(height: 10),
              _resultRow("To Unit", toUnit),

              const SizedBox(height: 16),

              // MESSAGE BOX
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: const Color(0xFF4D6E9D),
                  border: Border.all(
                    color: const Color(0xFF2FCBFF).withOpacity(0.7),
                    width: 1.2,
                  ),
                ),
                child: Text(
                  inputController.text.isEmpty
                      ? "Enter value to convert temperature."
                      : "Converted successfully 🌡️",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Colors.white.withOpacity(0.80),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // INPUT FIELD SAME AS LENGTH SCREEN
  Widget _inputField({
    required TextEditingController controller,
    required String label,
    Function(String)? onChanged,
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
        onChanged: onChanged,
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

  // DROPDOWN SAME AS LENGTH SCREEN
  Widget _unitDropdown({
    required String label,
    required String selected,
    required List<String> list,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: Colors.white.withOpacity(0.75),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF4D6E9D),
            borderRadius: BorderRadius.circular(18),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selected,
              isExpanded: true,
              dropdownColor: const Color(0xFF4D6E9D),
              icon: const Icon(
                Icons.arrow_drop_down_rounded,
                color: Color(0xFF2FCBFF),
                size: 28,
              ),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
              items: list.map((u) {
                return DropdownMenuItem(
                  value: u,
                  child: Text(u),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) onChanged(val);
              },
            ),
          ),
        ),
      ],
    );
  }

  // RESULT ROW SAME AS LENGTH SCREEN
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
