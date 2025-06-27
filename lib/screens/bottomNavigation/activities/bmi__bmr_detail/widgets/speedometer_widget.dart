import 'package:flutter/material.dart';
import 'package:speedometer_chart/speedometer_chart.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class SpeedometerWidget extends StatelessWidget {
  final double bmiValue;

  SpeedometerWidget({super.key, required this.bmiValue});

  @override
  Widget build(BuildContext context) {
    return SpeedometerChart.tick(
      title: Text('Data',style: StyleUtility.soraBoldE8E8E8TextStyle,),
      dimension: 250,
      hasTickSpace: true,
      hasIconPointer: true,
      minValue: 0,
      maxValue: 100,
      value: 23.4,
      // graphColor: [
      //   ColorUtility.color01CE34,
      //   ColorUtility.color94C530,
      //   ColorUtility.colorFECA2A,
      //   ColorUtility.colorF56200,
      //   ColorUtility.colorF50000,
      // ],
      pointerColor: Colors.white,
    );
  }
}

// Import your actual SpeedometerChart package and your style/color utility

// class SpeedometerWidget extends StatelessWidget {
//   final double bmiValue;
//   const SpeedometerWidget({super.key, required this.bmiValue});

//   @override
//   Widget build(BuildContext context) {
//     return SfRadialGauge(
//       axes: [
//         RadialAxis(
//           showLabels: true,
//           showAxisLine: true,
//           showLastLabel: false,
//           axisLabelStyle: GaugeTextStyle(color: Colors.white),
//           showTicks: true,
//           maximumLabels:5,
//           startAngle: 180,
//           labelFormat: "Entry {value}",
//           endAngle: 0,
//           minimum: 0,
//           showFirstLabel: true,
//           maximum: 10,
//           interval: 5,
//           ranges: [
//             GaugeRange(
//               startValue: 0,
//               endValue: 5,
//               color: ColorUtility.color00FF26,
//               // label: 'hii',
//               sizeUnit: GaugeSizeUnit.factor,
//               labelStyle: const GaugeTextStyle(fontSize: 20),
//               endWidth: 1,
//               startWidth: 1,
//             ),
//             GaugeRange(
//               startValue: 5,
//               endValue: 6,
//               color: Colors.grey.withOpacity(0.5),
//               label: '1.975',
//               sizeUnit: GaugeSizeUnit.factor,
//               labelStyle: const GaugeTextStyle(
//                 fontSize: 10,
//                 color: Colors.white,
//               ),
//               startWidth: 1,
//               endWidth: 1,
//             ),
//             GaugeRange(
//               startValue: 6,
//               endValue: 7,
//               color: Colors.grey.withOpacity(0.5),
//               label: '2.15',

//               sizeUnit: GaugeSizeUnit.factor,
//               labelStyle: const GaugeTextStyle(
//                 fontSize: 10,
//                 color: Colors.white,
//               ),
//               startWidth: 1,
//               endWidth: 1,
//             ),
//             GaugeRange(
//               startValue: 7,
//               endValue: 8,
//               color: Colors.grey.withOpacity(0.5),
//               label: '2.557',

//               sizeUnit: GaugeSizeUnit.factor,
//               labelStyle: const GaugeTextStyle(
//                 fontSize: 10,
//                 color: Colors.white,
//               ),
//               startWidth: 1,
//               endWidth: 1,
//             ),
//             GaugeRange(
//               startValue: 8,
//               endValue: 9,
//               color: Colors.grey.withOpacity(0.5),
//               label: '3.555',
//               sizeUnit: GaugeSizeUnit.factor,
//               labelStyle: const GaugeTextStyle(
//                 fontSize: 10,
//                 color: Colors.white,
//               ),
//               startWidth: 1,
//               endWidth: 1,
//             ),
//           ],
//           pointers: const <GaugePointer>[
//             NeedlePointer(
//               value: 4,
//               enableAnimation: true,
//               animationType: AnimationType.linear,
//               needleColor: Colors.white,
//             ),
//           ],
//         ),
//       ],
//     );
    // SfRadialGauge(
    //   axes: <RadialAxis>[
    //     RadialAxis(
    //       minimum: 0,
    //       maximum: 150,
    //       showTicks: true,
    //       ranges: <GaugeRange>[
    //         GaugeRange(startValue: 0, endValue: 50, color: Colors.green),
    //         GaugeRange(startValue: 50, endValue: 100, color: Colors.orange),
    //         GaugeRange(startValue: 100, endValue: 150, color: Colors.red),
    //       ],
    //       pointers: <GaugePointer>[NeedlePointer(value: bmiValue)],
    //       annotations: <GaugeAnnotation>[
    //         GaugeAnnotation(
    //           widget: Container(
    //             child: Text(
    //               '90.0',
    //               style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
    //             ),
    //           ),
    //           angle: 90,
    //           positionFactor: 0.5,
    //         ),
    //       ],
    //     ),
    //   ],
    // );
//   }
// }

// class SpeedometerWidget extends StatelessWidget {
//   final double bmiValue;
//   final double min;
//   final double max;
//   final double size;
//   final String title;

//   const SpeedometerWidget({
//     super.key,
//     required this.bmiValue,
//     this.min = 0,
//     this.max = 100,
//     this.size = 250,
//     this.title = 'BMI',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SpeedometerChart(
//           dimension: size,
//           // hasTickSpace: true,
//           graphColor: [
//             ColorUtility.color01CE34,
//             ColorUtility.color94C530,
//             ColorUtility.colorFECA2A,
//             ColorUtility.colorF56200,
//             ColorUtility.color01CE34,
//           ],
//           hasIconPointer: true,
//           minValue: min,
//           maxValue: max,
//           value: bmiValue,

//           pointerColor: Colors.white,
//         ),
//         const SizedBox(height: 16),

//         // Label Row
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: const [
//             _BmiZoneLabel('Underweight', ColorUtility.
//             colorF50000
//             // color01CE34
//             ),
//             _BmiZoneLabel('Normal', ColorUtility.color94C530),
//             _BmiZoneLabel('Overweight', ColorUtility.colorFECA2A),
//             _BmiZoneLabel('Obese', ColorUtility.colorF56200),
//             // _BmiZoneLabel('Severe', ColorUtility.colorF50000),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class _BmiZoneLabel extends StatelessWidget {
//   final String label;
//   final Color color;

//   const _BmiZoneLabel(this.label, this.color);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           width: 20,
//           height: 20,
//           decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         ),
//         const SizedBox(height: 4),
//         Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
//       ],
//     );
//   }
// }
