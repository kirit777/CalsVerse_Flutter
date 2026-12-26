import 'package:flutter/material.dart';

class TipCalculatorView extends StatefulWidget {
  const TipCalculatorView({super.key});

  @override
  State<TipCalculatorView> createState() => _TipCalculatorViewState();
}

class _TipCalculatorViewState extends State<TipCalculatorView> {
  final TextEditingController billController = TextEditingController();
  final TextEditingController tipController = TextEditingController();
  final TextEditingController peopleController =
      TextEditingController(text: "1");

  double tipAmount = 0;
  double totalBill = 0;
  double perPerson = 0;

  void calculateTip() {
    final bill = double.tryParse(billController.text) ?? 0;
    final tipPercent = double.tryParse(tipController.text) ?? 0;
    final people = int.tryParse(peopleController.text) ?? 1;

    if (bill <= 0 || tipPercent < 0 || people <= 0) {
      setState(() {
        tipAmount = 0;
        totalBill = 0;
        perPerson = 0;
      });
      return;
    }

    final tipValue = bill * (tipPercent / 100);
    final total = bill + tipValue;
    final each = total / people;

    setState(() {
      tipAmount = tipValue;
      totalBill = total;
      perPerson = each;
    });
  }

  void reset() {
    billController.clear();
    tipController.clear();
    peopleController.text = "1";

    setState(() {
      tipAmount = 0;
      totalBill = 0;
      perPerson = 0;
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
                "Tip Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),

              _inputField(
                controller: billController,
                label: "Bill Amount",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: tipController,
                label: "Tip Percentage (%)",
              ),
              const SizedBox(height: 14),

              _inputField(
                controller: peopleController,
                label: "Number of People",
              ),

              const SizedBox(height: 18),

              // BUTTONS (EMI STYLE)
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: calculateTip,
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

              _resultRow("Tip Amount", "₹ ${formatMoney(tipAmount)}"),
              const SizedBox(height: 10),

              _resultRow("Total Bill", "₹ ${formatMoney(totalBill)}"),
              const SizedBox(height: 10),

              _resultRow("Per Person", "₹ ${formatMoney(perPerson)}"),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF4D6E9D),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  perPerson == 0
                      ? "Enter values to calculate tip."
                      : "Each person should pay ₹${formatMoney(perPerson)} 💰",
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
