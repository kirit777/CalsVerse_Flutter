import 'package:flutter/material.dart';

class VATCalculatorView extends StatefulWidget {
  const VATCalculatorView({super.key});

  @override
  State<VATCalculatorView> createState() => _VATCalculatorViewState();
}

class _VATCalculatorViewState extends State<VATCalculatorView> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController vatController = TextEditingController();

  bool isAddMode = true;

  double vatAmount = 0;
  double finalAmount = 0;
  double baseAmount = 0;

  void calculateVAT() {
    final amount = double.tryParse(amountController.text) ?? 0;
    final vatPercent = double.tryParse(vatController.text) ?? 0;

    if (amount <= 0 || vatPercent <= 0) {
      setState(() {
        vatAmount = 0;
        finalAmount = 0;
        baseAmount = 0;
      });
      return;
    }

    if (isAddMode) {
      final vatValue = amount * (vatPercent / 100);
      final total = amount + vatValue;

      setState(() {
        baseAmount = amount;
        vatAmount = vatValue;
        finalAmount = total;
      });
    } else {
      final base = amount / (1 + (vatPercent / 100));
      final vatValue = amount - base;

      setState(() {
        baseAmount = base;
        vatAmount = vatValue;
        finalAmount = amount;
      });
    }
  }

  void reset() {
    amountController.clear();
    vatController.clear();

    setState(() {
      isAddMode = true;
      vatAmount = 0;
      finalAmount = 0;
      baseAmount = 0;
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
                "VAT Details",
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
                      title: "Add VAT",
                      isActive: isAddMode,
                      onTap: () {
                        setState(() {
                          isAddMode = true;
                          vatAmount = 0;
                          finalAmount = 0;
                          baseAmount = 0;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _modeButton(
                      title: "Remove VAT",
                      isActive: !isAddMode,
                      onTap: () {
                        setState(() {
                          isAddMode = false;
                          vatAmount = 0;
                          finalAmount = 0;
                          baseAmount = 0;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _inputField(
                controller: amountController,
                label: isAddMode ? "Amount (Without VAT)" : "Amount (With VAT)",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: vatController,
                label: "VAT Percentage (%)",
              ),

              const SizedBox(height: 18),

              // BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: calculateVAT,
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

              _resultRow("Base Amount", "₹ ${formatMoney(baseAmount)}"),
              const SizedBox(height: 10),

              _resultRow("VAT Amount", "₹ ${formatMoney(vatAmount)}"),
              const SizedBox(height: 10),

              _resultRow("Final Amount", "₹ ${formatMoney(finalAmount)}"),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  finalAmount == 0
                      ? "Enter values to calculate VAT."
                      : isAddMode
                          ? "VAT added successfully ✅"
                          : "VAT removed successfully ✅",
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

  // EMI STYLE MODE BUTTON
  Widget _modeButton({
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 54,
        decoration: BoxDecoration(
          color: isActive ? Colors.white : const Color(0xFF0B1A2C),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 13,
              color: isActive ? Colors.black : Colors.white,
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
