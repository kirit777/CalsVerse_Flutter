import 'package:flutter/material.dart';
import '../../../core/utils/app_feedback.dart';

class BasicCalculatorView extends StatefulWidget {
  const BasicCalculatorView({super.key});

  @override
  State<BasicCalculatorView> createState() => _BasicCalculatorViewState();
}

class _BasicCalculatorViewState extends State<BasicCalculatorView> {
  String expression = "";
  String result = "0";

  final List<String> history = [];

  String? activeOperator;

  bool isOperator(String value) {
    return value == "+" || value == "-" || value == "×" || value == "÷";
  }

  Future<void> onButtonTap(String value) async {
    await AppFeedback.click();

    setState(() {
      if (value == "AC") {
        expression = "";
        result = "0";
        activeOperator = null;
        return;
      }

      if (value == "⌫") {
        if (expression.isNotEmpty) {
          expression = expression.substring(0, expression.length - 1);
        }
        return;
      }

      if (value == "=") {
        if (expression.isNotEmpty) {
          history.insert(0, expression);
          if (history.length > 4) history.removeLast();
        }

        result = _evaluate(expression);
        expression = result;
        activeOperator = null;
        return;
      }

      if (expression.isEmpty && isOperator(value)) return;

      if (expression.isNotEmpty &&
          isOperator(expression.characters.last) &&
          isOperator(value)) {
        expression = expression.substring(0, expression.length - 1) + value;
        activeOperator = value;
        return;
      }

      if (value == ".") {
        final parts = expression.split(RegExp(r'[+\-×÷]'));
        if (parts.isNotEmpty && parts.last.contains(".")) return;
      }

      if (isOperator(value)) {
        activeOperator = value;
      }

      expression += value;
    });
  }

  String _evaluate(String exp) {
    try {
      exp = exp.replaceAll("×", "*").replaceAll("÷", "/");
      final value = _calculate(exp);

      if (value.isInfinite || value.isNaN) return "Error";

      if (value % 1 == 0) return value.toInt().toString();

      return value
          .toStringAsFixed(6)
          .replaceAll(RegExp(r'0+$'), '')
          .replaceAll(RegExp(r'\.$'), '');
    } catch (_) {
      return "Error";
    }
  }

  double _calculate(String exp) {
    List<String> tokens = _tokenize(exp);

    for (int i = 0; i < tokens.length; i++) {
      if (tokens[i] == "*" || tokens[i] == "/") {
        double left = double.parse(tokens[i - 1]);
        double right = double.parse(tokens[i + 1]);

        double calc = tokens[i] == "*" ? left * right : left / right;

        tokens.removeAt(i + 1);
        tokens.removeAt(i);
        tokens[i - 1] = calc.toString();
        i--;
      }
    }

    double total = double.parse(tokens[0]);
    for (int i = 1; i < tokens.length; i += 2) {
      String op = tokens[i];
      double num = double.parse(tokens[i + 1]);

      if (op == "+") total += num;
      if (op == "-") total -= num;
    }

    return total;
  }

  List<String> _tokenize(String exp) {
    List<String> tokens = [];
    String current = "";

    for (int i = 0; i < exp.length; i++) {
      String char = exp[i];

      if ("0123456789.".contains(char)) {
        current += char;
      } else if ("+-*/".contains(char)) {
        if (current.isNotEmpty) {
          tokens.add(current);
          current = "";
        }
        tokens.add(char);
      }
    }

    if (current.isNotEmpty) tokens.add(current);

    return tokens;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent, // background exact
      child: Column(
        children: [
          const SizedBox(height: 12),

          // HISTORY (FADED RIGHT)
          Padding(
            padding: const EdgeInsets.only(right: 20, top: 10),
            child: Align(
              alignment: Alignment.topRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: history.map((h) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      h,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white.withOpacity(0.18),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const Spacer(),

          // DISPLAY BAR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Container(
              height: 62,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                expression.isEmpty ? "0" : expression,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          // BUTTON AREA
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
            decoration: const BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(26),
              ),
            ),
            child: Column(
              children: [
                _row(["AC", "⌫", "%", "÷"]),
                const SizedBox(height: 14),
                _row(["7", "8", "9", "×"]),
                const SizedBox(height: 14),
                _row(["4", "5", "6", "-"]),
                const SizedBox(height: 14),
                _row(["1", "2", "3", "+"]),
                const SizedBox(height: 14),
                _row(["0", "00", ".", "="]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(List<String> values) {
    return Row(
      children: values.map((text) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: SizedBox(
              height: 74,
              child: _calcButton(text),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _calcButton(String text) {
    final bool operator =
        isOperator(text) || text == "÷" || text == "×" || text == "-" || text == "+";

    final bool isActive = activeOperator == text;

    Color bg = Colors.white;
    Color fg = Colors.black;

    if (operator) {
      bg = isActive ? const Color(0xFF5A3320) : const Color(0xFF7A8596);
      fg = Colors.white;
    }

    if (text == "=" || text == "AC") {
      bg = Colors.white;
      fg = Colors.black;
    }

    return GestureDetector(
      onTap: () => onButtonTap(text),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: text == "⌫"
              ? const Icon(
                  Icons.backspace_outlined,
                  size: 22,
                  color: Colors.black,
                )
              : Text(
                  text,
                  style: TextStyle(
                    fontSize: operator ? 20 : 24,
                    fontWeight: FontWeight.w900,
                    color: fg,
                  ),
                ),
        ),
      ),
    );
  }
}
