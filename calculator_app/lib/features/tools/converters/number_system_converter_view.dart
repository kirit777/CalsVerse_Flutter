import 'package:flutter/material.dart';

class NumberSystemConverterView extends StatefulWidget {
  const NumberSystemConverterView({super.key});

  @override
  State<NumberSystemConverterView> createState() =>
      _NumberSystemConverterViewState();
}

class _NumberSystemConverterViewState extends State<NumberSystemConverterView> {
  final TextEditingController inputController = TextEditingController();

  final List<String> units = [
    "Binary (2)",
    "Octal (8)",
    "Decimal (10)",
    "Hex (16)",
  ];

  String fromUnit = "Decimal (10)";
  String toUnit = "Binary (2)";

  String outputValue = "-";
  String errorText = "";

  List<String> get filteredToUnits => units.where((u) => u != fromUnit).toList();
  List<String> get filteredFromUnits =>
      units.where((u) => u != toUnit).toList();

  int getBase(String unit) {
    switch (unit) {
      case "Binary (2)":
        return 2;
      case "Octal (8)":
        return 8;
      case "Decimal (10)":
        return 10;
      case "Hex (16)":
        return 16;
      default:
        return 10;
    }
  }

  bool isValidInput(String input, int base) {
    final allowed = base == 2
        ? RegExp(r'^[0-1]+$')
        : base == 8
            ? RegExp(r'^[0-7]+$')
            : base == 10
                ? RegExp(r'^[0-9]+$')
                : RegExp(r'^[0-9a-fA-F]+$');

    return allowed.hasMatch(input);
  }

  void convert() {
    final input = inputController.text.trim();

    if (input.isEmpty) {
      setState(() {
        outputValue = "-";
        errorText = "";
      });
      return;
    }

    final fromBase = getBase(fromUnit);
    final toBase = getBase(toUnit);

    if (!isValidInput(input, fromBase)) {
      setState(() {
        outputValue = "-";
        errorText = "Invalid input for $fromUnit";
      });
      return;
    }

    try {
      final decimalValue = int.parse(input, radix: fromBase);
      final converted = decimalValue.toRadixString(toBase).toUpperCase();

      setState(() {
        outputValue = converted;
        errorText = "";
      });
    } catch (e) {
      setState(() {
        outputValue = "-";
        errorText = "Conversion failed";
      });
    }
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
      fromUnit = "Decimal (10)";
      toUnit = "Binary (2)";
      outputValue = "-";
      errorText = "";
    });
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
                "Number System Converter",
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
                errorText: errorText,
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

              _resultRow("Converted Value", outputValue),
              const SizedBox(height: 10),
              _resultRow("To System", toUnit),

              const SizedBox(height: 16),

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
                  outputValue == "-"
                      ? "Enter value to convert number system."
                      : "Converted successfully 🔢",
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
    required String errorText,
    Function(String)? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF4D6E9D),
            borderRadius: BorderRadius.circular(18),
          ),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.text,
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
        ),

        if (errorText.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            errorText,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Colors.redAccent,
            ),
          ),
        ],
      ],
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
