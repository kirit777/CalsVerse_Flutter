import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CurrencyConverterView extends StatefulWidget {
  const CurrencyConverterView({super.key});

  @override
  State<CurrencyConverterView> createState() => _CurrencyConverterViewState();
}

class _CurrencyConverterViewState extends State<CurrencyConverterView> {
  final TextEditingController inputController = TextEditingController();

  final List<String> currencies = [
    "INR (₹)",
    "USD (\$)",
    "EUR (€)",
    "GBP (£)",
    "AED (د.إ)",
    "CAD (\$)",
    "AUD (\$)",
    "JPY (¥)",
  ];

  final Map<String, String> currencyCodes = {
    "INR (₹)": "INR",
    "USD (\$)": "USD",
    "EUR (€)": "EUR",
    "GBP (£)": "GBP",
    "AED (د.إ)": "AED",
    "CAD (\$)": "CAD",
    "AUD (\$)": "AUD",
    "JPY (¥)": "JPY",
  };

  Map<String, double> usdRates = {};
  bool isLoading = true;
  String lastUpdated = "";

  String fromCurrency = "USD (\$)";
  String toCurrency = "INR (₹)";
  double outputValue = 0;

  List<String> get filteredToCurrencies =>
      currencies.where((c) => c != fromCurrency).toList();

  List<String> get filteredFromCurrencies =>
      currencies.where((c) => c != toCurrency).toList();

  @override
  void initState() {
    super.initState();
    loadRates();
  }

  String todayKey() {
    final now = DateTime.now();
    return "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
  }

  Future<void> loadRates() async {
    final prefs = await SharedPreferences.getInstance();

    final savedDate = prefs.getString("currency_date") ?? "";
    final savedRatesJson = prefs.getString("currency_rates") ?? "";

    if (savedRatesJson.isNotEmpty && savedDate == todayKey()) {
      final decoded = jsonDecode(savedRatesJson) as Map<String, dynamic>;

      setState(() {
        usdRates = decoded.map(
          (key, value) => MapEntry(key, (value as num).toDouble()),
        );
        isLoading = false;
        lastUpdated = savedDate;
      });

      convert();
      return;
    }

    await fetchRatesFromApi();
  }

  Future<void> fetchRatesFromApi() async {
    try {
      final url = Uri.parse("https://open.er-api.com/v6/latest/USD");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        if (jsonData["result"] == "success") {
          final rates = jsonData["rates"] as Map<String, dynamic>;
          final Map<String, double> filteredRates = {};

          for (var entry in currencyCodes.entries) {
            final code = entry.value;
            if (rates.containsKey(code)) {
              filteredRates[entry.key] = (rates[code] as num).toDouble();
            }
          }

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString("currency_date", todayKey());
          await prefs.setString("currency_rates", jsonEncode(filteredRates));

          setState(() {
            usdRates = filteredRates;
            isLoading = false;
            lastUpdated = todayKey();
          });

          convert();
        } else {
          setState(() => isLoading = false);
        }
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  void convert() {
    if (usdRates.isEmpty) return;

    final input = double.tryParse(inputController.text) ?? 0;

    if (input == 0) {
      setState(() => outputValue = 0);
      return;
    }

    final fromRate = usdRates[fromCurrency] ?? 1.0;
    final toRate = usdRates[toCurrency] ?? 1.0;

    final valueInUsd = input / fromRate;
    final converted = valueInUsd * toRate;

    setState(() {
      outputValue = converted;
    });
  }

  void swapCurrencies() {
    setState(() {
      final temp = fromCurrency;
      fromCurrency = toCurrency;
      toCurrency = temp;
    });

    convert();
  }

  void reset() {
    inputController.clear();
    setState(() {
      outputValue = 0;
      fromCurrency = "USD (\$)";
      toCurrency = "INR (₹)";
    });
  }

  String format(double value) {
    if (value == 0) return "0";
    return value.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    if (fromCurrency == toCurrency) {
      toCurrency = filteredToCurrencies.first;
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
                "Currency Converter",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),

              Text(
                isLoading ? "Fetching exchange rates..." : "Rates updated: $lastUpdated",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Colors.white.withOpacity(0.75),
                ),
              ),

              const SizedBox(height: 16),

              _inputField(
                controller: inputController,
                label: "Enter Amount",
                onChanged: (_) => convert(),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _currencyDropdown(
                      label: "From",
                      selected: fromCurrency,
                      list: filteredFromCurrencies,
                      onChanged: (val) {
                        setState(() {
                          fromCurrency = val;
                          if (fromCurrency == toCurrency) {
                            toCurrency = filteredToCurrencies.first;
                          }
                        });
                        convert();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),

                  GestureDetector(
                    onTap: swapCurrencies,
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
                    child: _currencyDropdown(
                      label: "To",
                      selected: toCurrency,
                      list: filteredToCurrencies,
                      onChanged: (val) {
                        setState(() {
                          toCurrency = val;
                          if (fromCurrency == toCurrency) {
                            fromCurrency = filteredFromCurrencies.first;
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

              _resultRow("Converted Amount", format(outputValue)),
              const SizedBox(height: 10),
              _resultRow("To Currency", toCurrency),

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
                  isLoading
                      ? "Loading currency rates..."
                      : inputController.text.isEmpty
                          ? "Enter value to convert currency."
                          : "Converted successfully 💱",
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

  // SAME TEXTFIELD STYLE AS LENGTH SCREEN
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

  // SAME DROPDOWN STYLE AS LENGTH SCREEN
  Widget _currencyDropdown({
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

  // RESULT ROW STYLE SAME AS LENGTH SCREEN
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
