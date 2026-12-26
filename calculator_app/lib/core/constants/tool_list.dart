import 'package:flutter/material.dart';

enum ToolType {
  basicCalculator,
  emiCalculator,
  sipCalculator,
  bmiCalculator,
  ageCalculator,
  gstCalculator,
  vatCalculator,
  tipCalculator,
  percentageCalculator,
  discountCalculator,

  lengthConverter,
  weightConverter,
  dataConverter,
  temperatureConverter,
  numberSystemConverter,
  angleConverter,
  forceConverter,
  powerConverter,
  speedConverter,
  currencyConverter,

  simpleInterestCalculator,
  compoundInterestCalculator,
  fdCalculator,
  rdCalculator,

  areaConverter,
  volumeConverter,
  timeConverter,
  pressureConverter,
  energyConverter,
  frequencyConverter,
}

class ToolItem {
  final String title;
  final ToolType type;
  final String category;
  final IconData icon;

  const ToolItem({
    required this.title,
    required this.type,
    required this.category,
    required this.icon,
  });
}

class ToolList {
  static const List<ToolItem> allTools = [
    // ---------------- CALCULATORS ----------------
    ToolItem(
      title: "Basic Calculator",
      type: ToolType.basicCalculator,
      category: "Calculator",
      icon: Icons.calculate_rounded,
    ),
    ToolItem(
      title: "EMI Calculator",
      type: ToolType.emiCalculator,
      category: "Calculator",
      icon: Icons.payments_rounded,
    ),
    ToolItem(
      title: "SIP Calculator",
      type: ToolType.sipCalculator,
      category: "Calculator",
      icon: Icons.trending_up_rounded,
    ),
    ToolItem(
      title: "BMI Calculator",
      type: ToolType.bmiCalculator,
      category: "Calculator",
      icon: Icons.monitor_weight_rounded,
    ),
    ToolItem(
      title: "Age Calculator",
      type: ToolType.ageCalculator,
      category: "Calculator",
      icon: Icons.cake_rounded,
    ),
    ToolItem(
      title: "GST Calculator",
      type: ToolType.gstCalculator,
      category: "Calculator",
      icon: Icons.receipt_long_rounded,
    ),
    ToolItem(
      title: "VAT Calculator",
      type: ToolType.vatCalculator,
      category: "Calculator",
      icon: Icons.account_balance_rounded,
    ),
    ToolItem(
      title: "Tip Calculator",
      type: ToolType.tipCalculator,
      category: "Calculator",
      icon: Icons.restaurant_rounded,
    ),
    ToolItem(
      title: "Percentage Calculator",
      type: ToolType.percentageCalculator,
      category: "Calculator",
      icon: Icons.percent_rounded,
    ),
    ToolItem(
      title: "Discount Calculator",
      type: ToolType.discountCalculator,
      category: "Calculator",
      icon: Icons.local_offer_rounded,
    ),

    // ---------------- CONVERTERS ----------------
    ToolItem(
      title: "Length Converter",
      type: ToolType.lengthConverter,
      category: "Converter",
      icon: Icons.straighten_rounded,
    ),
    ToolItem(
      title: "Weight Converter",
      type: ToolType.weightConverter,
      category: "Converter",
      icon: Icons.fitness_center_rounded,
    ),
    ToolItem(
      title: "Data Converter",
      type: ToolType.dataConverter,
      category: "Converter",
      icon: Icons.storage_rounded,
    ),
    ToolItem(
      title: "Temperature Converter",
      type: ToolType.temperatureConverter,
      category: "Converter",
      icon: Icons.thermostat_rounded,
    ),
    ToolItem(
      title: "Number System Converter",
      type: ToolType.numberSystemConverter,
      category: "Converter",
      icon: Icons.numbers_rounded,
    ),
    ToolItem(
      title: "Angle Converter",
      type: ToolType.angleConverter,
      category: "Converter",
      icon: Icons.rotate_right_rounded,
    ),
    ToolItem(
      title: "Force Converter",
      type: ToolType.forceConverter,
      category: "Converter",
      icon: Icons.flash_on_rounded,
    ),
    ToolItem(
      title: "Power Converter",
      type: ToolType.powerConverter,
      category: "Converter",
      icon: Icons.bolt_rounded,
    ),
    ToolItem(
      title: "Speed Converter",
      type: ToolType.speedConverter,
      category: "Converter",
      icon: Icons.speed_rounded,
    ),
    ToolItem(
      title: "Currency Converter",
      type: ToolType.currencyConverter,
      category: "Converter",
      icon: Icons.currency_exchange_rounded,
    ),

    // ---------------- FINANCE ----------------
    ToolItem(
      title: "Simple Interest",
      type: ToolType.simpleInterestCalculator,
      category: "Calculator",
      icon: Icons.savings_rounded,
    ),
    ToolItem(
      title: "Compound Interest",
      type: ToolType.compoundInterestCalculator,
      category: "Calculator",
      icon: Icons.auto_graph_rounded,
    ),
    ToolItem(
      title: "FD Calculator",
      type: ToolType.fdCalculator,
      category: "Calculator",
      icon: Icons.account_balance_wallet_rounded,
    ),
    ToolItem(
      title: "RD Calculator",
      type: ToolType.rdCalculator,
      category: "Calculator",
      icon: Icons.wallet_rounded,
    ),

    // ---------------- EXTRA CONVERTERS ----------------
    ToolItem(
      title: "Area Converter",
      type: ToolType.areaConverter,
      category: "Converter",
      icon: Icons.crop_square_rounded,
    ),
    ToolItem(
      title: "Volume Converter",
      type: ToolType.volumeConverter,
      category: "Converter",
      icon: Icons.water_drop_rounded,
    ),
    ToolItem(
      title: "Time Converter",
      type: ToolType.timeConverter,
      category: "Converter",
      icon: Icons.access_time_rounded,
    ),
    ToolItem(
      title: "Pressure Converter",
      type: ToolType.pressureConverter,
      category: "Converter",
      icon: Icons.compress_rounded,
    ),
    ToolItem(
      title: "Energy Converter",
      type: ToolType.energyConverter,
      category: "Converter",
      icon: Icons.energy_savings_leaf_rounded,
    ),
    ToolItem(
      title: "Frequency Converter",
      type: ToolType.frequencyConverter,
      category: "Converter",
      icon: Icons.graphic_eq_rounded,
    ),
  ];
}
