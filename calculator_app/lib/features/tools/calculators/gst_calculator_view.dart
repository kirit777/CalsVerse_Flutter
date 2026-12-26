import 'package:flutter/material.dart';

class GSTCalculatorView extends StatefulWidget {
  const GSTCalculatorView({super.key});

  @override
  State<GSTCalculatorView> createState() => _GSTCalculatorViewState();
}

class _GSTCalculatorViewState extends State<GSTCalculatorView> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController gstController = TextEditingController();

  bool isAddMode = true;

  double gstAmount = 0;
  double finalAmount = 0;
  double originalAmount = 0;

  void calculateGST() {
    final amount = double.tryParse(amountController.text) ?? 0;
    final gstPercent = double.tryParse(gstController.text) ?? 0;

    if (amount <= 0 || gstPercent <= 0) {
      setState(() {
        gstAmount = 0;
        finalAmount = 0;
        originalAmount = 0;
      });
      return;
    }

    if (isAddMode) {
      final gstValue = amount * (gstPercent / 100);
      final total = amount + gstValue;

      setState(() {
        originalAmount = amount;
        gstAmount = gstValue;
        finalAmount = total;
      });
    } else {
      final base = amount / (1 + (gstPercent / 100));
      final gstValue = amount - base;

      setState(() {
        originalAmount = base;
        gstAmount = gstValue;
        finalAmount = amount;
      });
    }
  }

  void reset() {
    amountController.clear();
    gstController.clear();

    setState(() {
      gstAmount = 0;
      finalAmount = 0;
      originalAmount = 0;
      isAddMode = true;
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
                "GST Calculator",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              // MODE BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: _modeButton(
                      title: "Add GST",
                      isActive: isAddMode,
                      onTap: () => setState(() => isAddMode = true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _modeButton(
                      title: "Remove GST",
                      isActive: !isAddMode,
                      onTap: () => setState(() => isAddMode = false),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _inputField(
                controller: amountController,
                label: isAddMode
                    ? "Amount (Without GST)"
                    : "Amount (With GST)",
              ),

              const SizedBox(height: 14),

              _inputField(
                controller: gstController,
                label: "GST Percentage (%)",
              ),

              const SizedBox(height: 18),

              // BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: calculateGST,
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

              _resultRow(
                isAddMode ? "Base Amount" : "Original Amount",
                "₹ ${formatMoney(originalAmount)}",
              ),
              const SizedBox(height: 10),

              _resultRow("GST Amount", "₹ ${formatMoney(gstAmount)}"),
              const SizedBox(height: 10),

              _resultRow(
                isAddMode ? "Final Amount" : "Amount With GST",
                "₹ ${formatMoney(finalAmount)}",
              ),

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
                      ? "Enter values to calculate GST."
                      : (isAddMode
                          ? "GST Added Successfully ✅"
                          : "GST Removed Successfully ✅"),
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
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 50,
        decoration: BoxDecoration(
          color: isActive ? Colors.white : const Color(0xFF4D6E9D),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 13,
              color: isActive ? Colors.black : Colors.white.withOpacity(0.85),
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
