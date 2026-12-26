import 'package:flutter/material.dart';
import '../../core/constants/tool_list.dart';
import '../../core/widgets/app_card.dart';
import 'calculators/basic_calculator_view.dart';
import 'calculators/emi_calculator_view.dart';
import 'calculators/sip_calculator_view.dart';
import 'calculators/bmi_calculator_view.dart';
import 'calculators/gst_calculator_view.dart';
import 'calculators/discount_calculator_view.dart';
import 'calculators/tip_calculator_view.dart';
import 'calculators/percentage_calculator_view.dart';
import 'calculators/vat_calculator_view.dart';
import 'calculators/age_calculator_view.dart';
import 'converters/length_converter_view.dart';
import 'converters/weight_converter_view.dart';
import 'converters/temperature_converter_view.dart';
import 'converters/data_converter_view.dart';
import 'converters/number_system_converter_view.dart';
import 'converters/angle_converter_view.dart';
import 'converters/force_converter_view.dart';
import 'converters/power_converter_view.dart';
import 'converters/speed_converter_view.dart';
import 'converters/currency_converter_view.dart';
import 'calculators/simple_interest_calculator_view.dart';
import 'calculators/compound_interest_calculator_view.dart';
import 'calculators/fd_calculator_view.dart';
import 'calculators/rd_calculator_view.dart';
import 'converters/area_converter_view.dart';
import 'converters/volume_converter_view.dart';
import 'converters/time_converter_view.dart';
import 'converters/pressure_converter_view.dart';
import 'converters/energy_converter_view.dart';
import 'converters/frequency_converter_view.dart';





class ToolRenderer extends StatelessWidget {
  final ToolType tool;

  const ToolRenderer({super.key, required this.tool});

  @override
  Widget build(BuildContext context) {
    switch (tool) {
      case ToolType.basicCalculator:
       return const BasicCalculatorView();
      case ToolType.emiCalculator:
        return const EMICalculatorView();
      case ToolType.sipCalculator:
        return const SIPCalculatorView();
      case ToolType.bmiCalculator:
        return const BMICalculatorView();
      case ToolType.gstCalculator:
        return const GSTCalculatorView();
      case ToolType.vatCalculator:
        return const VATCalculatorView();
      case ToolType.tipCalculator:
        return const TipCalculatorView();
      case ToolType.percentageCalculator:
         return const PercentageCalculatorView();
      case ToolType.discountCalculator:
        return const DiscountCalculatorView();

      case ToolType.lengthConverter:
        return const LengthConverterView();
      case ToolType.weightConverter:
        return const WeightConverterView();
      case ToolType.dataConverter:
        return const DataConverterView();
      case ToolType.temperatureConverter:
        return const TemperatureConverterView();
      case ToolType.numberSystemConverter:
         return const NumberSystemConverterView();
      case ToolType.angleConverter:
        return const AngleConverterView();
      case ToolType.forceConverter:
        return const ForceConverterView();
      case ToolType.powerConverter:
        return const PowerConverterView();
      case ToolType.speedConverter:
        return const SpeedConverterView();
      case ToolType.currencyConverter:
        return const CurrencyConverterView();

      case ToolType.ageCalculator:
        return const AgeCalculatorView();
      case ToolType.simpleInterestCalculator:
        return const SimpleInterestCalculatorView();
      case ToolType.compoundInterestCalculator:
        return const CompoundInterestCalculatorView();
      case ToolType.fdCalculator:
        return const FDCalculatorView();
      case ToolType.rdCalculator:
        return const RDCalculatorView();

      case ToolType.areaConverter:
        return const AreaConverterView();
      case ToolType.volumeConverter:
        return const VolumeConverterView();
      case ToolType.timeConverter:
        return const TimeConverterView();
      case ToolType.pressureConverter:
        return const PressureConverterView();
      case ToolType.energyConverter:
       return const EnergyConverterView();
      case ToolType.frequencyConverter:
        return const FrequencyConverterView();
    }
  }
}

class _ToolPlaceholder extends StatelessWidget {
  final String title;

  const _ToolPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            "This is placeholder.\nIn next steps we will build this tool fully.",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
