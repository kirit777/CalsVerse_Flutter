import 'package:flutter/material.dart';

class EnergyConverterView extends StatefulWidget {
  const EnergyConverterView({super.key});

  @override
  State<EnergyConverterView> createState() => _EnergyConverterViewState();
}

class _EnergyConverterViewState extends State<EnergyConverterView> {
  final TextEditingController inputController = TextEditingController();

  final List<String> units = [
    "Joule (J)",
    "Kilojoule (kJ)",
    "Calorie (cal)",
    "Kilocalorie (kcal)",
    "Watt-hour (Wh)",
    "Kilowatt-hour (kWh)",
  ];

  String fromUnit = "Joule (J)";
  String toUnit = "Kilojoule (kJ)";

  double outputValue = 0;

  List<String> get filteredToUnits => units.where((u) => u != fromUnit).toList();
  List<String> get filteredFromUnits => units.where((u) => u != toUnit).toList();

  double getFactor(String unit) {
    switch (unit) {
      case "Joule (J)":
        return 1;
      case "Kilojoule (kJ)":
        return 1000;
      case "Calorie (cal)":
        return 4.184;
      case "Kilocalorie (kcal)":
        return 4184;
      case "Watt-hour (Wh)":
        return 3600;
      case "Kilowatt-hour (kWh)":
        return 3600000;
      default:
        return 1;
    }
  }

  void convert() {
    final input = double.tryParse(inputController.text) ?? 0;

    if (input == 0) {
      setState(() => outputValue = 0);
      return;
    }

    final fromFactor = getFactor(fromUnit);
    final toFactor = getFactor(toUnit);

    final valueInJoule = input * fromFactor;
    final converted = valueInJoule / toFactor;

    setState(() {
      outputValue = converted;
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
      fromUnit = "Joule (J)";
      toUnit = "Kilojoule (kJ)";
    });
  }

  String format(double value) {
    if (value == 0) return "0";
    return value
        .toStringAsFixed(8)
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
        // INPUT CARD (LENGTH STYLE)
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
                "Energy Converter",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              _inputField(
                controller: inputController,
                label: "Enter Energy Value",
                onChanged: (_) => convert(),
              ),

              const SizedBox(height: 16),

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

        // RESULT CARD (LENGTH STYLE)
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

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
                      ? "Enter value to convert energy."
                      : "Converted successfully 🔥",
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

  // TEXTFIELD (SAME BG AS CONTAINER)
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

  // DROPDOWN (LENGTH STYLE)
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

  // RESULT ROW (LENGTH STYLE)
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
