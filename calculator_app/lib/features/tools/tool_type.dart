enum ToolType {
  basicCalculator("basicCalculator"),
  emiCalculator("emiCalculator"),
  sipCalculator("sipCalculator"),
  bmiCalculator("bmiCalculator"),
  gstCalculator("gstCalculator"),
  vatCalculator("vatCalculator"),
  tipCalculator("tipCalculator"),
  percentageCalculator("percentageCalculator"),
  discountCalculator("discountCalculator"),
  lengthConverter("lengthConverter"),
  weightConverter("weightConverter"),
  dataConverter("dataConverter"),
  temperatureConverter("temperatureConverter"),
  numberSystemConverter("numberSystemConverter"),
  angleConverter("angleConverter"),
  forceConverter("forceConverter"),
  powerConverter("powerConverter"),
  speedConverter("speedConverter"),
  currencyConverter("currencyConverter"),

  simpleInterestCalculator("simpleInterestCalculator"),
  compoundInterestCalculator("compoundInterestCalculator"),
  fdCalculator("fdCalculator"),
  rdCalculator("rdCalculator"),

  areaConverter("areaConverter"),
  volumeConverter("volumeConverter"),
  timeConverter("timeConverter"),
  pressureConverter("pressureConverter"),
  energyConverter("energyConverter"),
  frequencyConverter("frequencyConverter");

  final String id;
  const ToolType(this.id);

  static ToolType fromId(String id) {
    return ToolType.values.firstWhere(
      (tool) => tool.id == id,
      orElse: () => ToolType.basicCalculator,
    );
  }
}
