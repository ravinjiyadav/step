import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class SpeedometerWidget extends StatelessWidget {
  final num bmiValue;

  SpeedometerWidget({super.key, required this.bmiValue});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250.h,
      padding: EdgeInsets.all(0),
      child: SfRadialGauge(
        axes: [
          RadialAxis(
            canScaleToFit: true,
            maximumLabels: 4,
            minimum: 0,
            radiusFactor: 1.12,
            maximum: 40,
            interval: 5,
            startAngle: 180,
            endAngle: 0,
            majorTickStyle: MajorTickStyle(
              length: 0.1,
              thickness: 0.2,
              color: Color(0xFF1A1A1A),
            ),
            minorTickStyle: MinorTickStyle(
              length: 0.05,
              thickness: 0.1,
              color: Color(0xFF1A1A1A),
            ),
            labelsPosition: ElementsPosition.outside,
            showLabels: true,
            showLastLabel: true,
            axisLineStyle: const AxisLineStyle(
              thickness: 70.0,
              color: Color(0xFF1A1A1A),
            ),
            axisLabelStyle: GaugeTextStyle(color: Colors.white),
            pointers: [
              NeedlePointer(
                needleColor: ColorUtility.colorFFFFF,
                value: bmiValue.toDouble(),
                enableAnimation: true,
                needleLength: 0.41,
                needleStartWidth: 1,
                needleEndWidth: 2,
                knobStyle: KnobStyle(
                  knobRadius: 0.08,
                  color: ColorUtility.colorFFFFF,
                  borderColor: ColorUtility.color1A1A1A,
                  borderWidth: 0.02,
                ),
                tailStyle: TailStyle(
                  length: 0.1,
                  width: 2,
                  color: ColorUtility.colorFFFFF,
                ),
              ),
            ],
            ranges: [
              GaugeRange(
                startValue: 0,
                sizeUnit: GaugeSizeUnit.logicalPixel,
                endValue: 10,
                color: ColorUtility.colorBC2020,
                startWidth: 70.w,
                endWidth: 70.w,
              ),
              GaugeRange(
                startValue: 10,
                sizeUnit: GaugeSizeUnit.logicalPixel,
                endValue: 15,
                color: Colors.orangeAccent,
                startWidth: 70.w,
                endWidth: 70.w,
              ),
              GaugeRange(
                startValue: 15,
                endValue: 18.5,
                color: ColorUtility.colorFCE400,
                startWidth: 70.w,
                endWidth: 70.w,
              ),
              GaugeRange(
                startValue: 18.5,
                endValue: 25,
                color: ColorUtility.color1C8137,
                startWidth: 70.w,
                endWidth: 70.w,
              ),
              GaugeRange(
                startValue: 25,
                endValue: 30,
                color: ColorUtility.colorFCE400,
                startWidth: 70.w,
                endWidth: 70.w,
              ),
              GaugeRange(
                startValue: 30,
                endValue: 35,
                color: Colors.orangeAccent,
                startWidth: 70.w,
                endWidth: 70.w,
              ),
              GaugeRange(
                startValue: 35,
                endValue: 40,
                color: ColorUtility.colorBC2020,
                startWidth: 70.w,
                endWidth: 70.w,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
