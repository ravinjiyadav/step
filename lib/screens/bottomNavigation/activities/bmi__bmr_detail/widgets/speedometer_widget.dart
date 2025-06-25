import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:speedometer_chart/speedometer_chart.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class SpeedometerWidget extends StatelessWidget {
  final double bmiValue;

  SpeedometerWidget({Key? key, this.bmiValue = 23.4}) : super(key: key);

  // @override
  // Widget build(BuildContext context) {
  //   return SpeedometerChart(
  //     dimension: 200,
  //     minValue: 0,
  //     maxValue: 100,
  //     value: 75,
  //     graphColor: [
  //       ColorUtility.color01CE34,
  //       ColorUtility.color94C530,
  //       ColorUtility.colorFECA2A,
  //       ColorUtility.colorF56200,
  //       ColorUtility.colorF50000,
  //     ],
  //     pointerColor: Colors.white,
  //   );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300.h,
      child: SfRadialGauge(
        animationDuration: 1000,
        axes: <RadialAxis>[
          RadialAxis(
            startAngle: 180,
            interval: 0.10,
            endAngle: 0,
            minimum: 10,
            maximum: 40,
            showTicks: false,
            showLabels: false,
            radiusFactor: 1.0,
            axisLineStyle: AxisLineStyle(
              thickness: 0.3,
              thicknessUnit: GaugeSizeUnit.factor,
              cornerStyle: CornerStyle.bothFlat,
              color: Colors.grey.shade800,
              gradient: SweepGradient(
                colors: <Color>[
                  Colors.green,
                  Colors.yellow,
                  Colors.orange,
                  Colors.red,
                ],
                stops: <double>[0.25, 0.5, 0.75, 1],
              ),
            ),
            pointers: <GaugePointer>[
              NeedlePointer(
                value: bmiValue,
                needleLength: 0.4,
                needleColor: Colors.white,
                knobStyle: KnobStyle(
                  knobRadius: 0.15,
                  color: Colors.white,
                  borderColor: Colors.black,
                  borderWidth: 0.02,
                ),
              ),
            ],
            showAxisLine: true,
            // annotations: <GaugeAnnotation>[
            //   GaugeAnnotation(
            //     widget: Column(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         // Container(
            //         //   padding: const EdgeInsets.symmetric(
            //         //     vertical: 4,
            //         //     horizontal: 12,
            //         //   ),
            //         //   decoration: BoxDecoration(
            //         //     color: Colors.deepPurple,
            //         //     borderRadius: BorderRadius.circular(8),
            //         //   ),
            //         //   child: const Text(
            //         //     '200 × 100',
            //         //     style: TextStyle(color: Colors.white),
            //         //   ),
            //         // ),

            //         // const SizedBox(height: 8),
            //         // const Icon(Icons.remove_red_eye, color: Colors.white),
            //       ],
            //     ),
            //     angle: 90,
            //     positionFactor: 0.1,
            //   ),
            // ],
         
          ),
        ],
      ),
    );
  }
}
