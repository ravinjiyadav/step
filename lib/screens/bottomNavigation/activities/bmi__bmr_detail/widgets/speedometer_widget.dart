import 'package:flutter/material.dart';
import 'package:speedometer_chart/speedometer_chart.dart';
import 'package:step_app/utilities/color_utility.dart';

class SpeedometerWidget extends StatelessWidget {
  final double bmiValue;

  SpeedometerWidget({Key? key, this.bmiValue = 23.4}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SpeedometerChart(
      dimension: 300,
      minValue: 0,
      maxValue: 100,
      value: 23.4,
      graphColor: [
        ColorUtility.color01CE34,
        ColorUtility.color94C530,
        ColorUtility.colorFECA2A,
        ColorUtility.colorF56200,
        ColorUtility.colorF50000,
      ],
      pointerColor: Colors.white,
    );
  }
}
