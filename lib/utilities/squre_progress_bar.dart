// ignore_for_file: prefer_const_constructors, avoid_print

import 'dart:math';
import 'dart:ui';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

class _MyBorderPainter extends CustomPainter {
  _MyBorderPainter(
      {required this.progress, required this.borderColor, this.strokeWdth});
  double progress; // desirable value for corners side
  double? strokeWdth;
  List<Color> borderColor;

  @override
  void paint(Canvas canvas, Size size) {
    double x = min(size.height, size.width);
    double x2 = x / 2;

    Paint paintt = Paint()
      // ..shader = ui.Gradient.linear(Offset(x2, x2), Offset(x2, x2), borderColor)
      // ..color = progress == 0 ? Colors.transparent : borderColor
      ..shader = RadialGradient(
              colors: progress == 0 ? [Colors.transparent] : borderColor)
          .createShader(Rect.fromCircle(
        center: Offset(x2, x2),
        radius: x2,
      ))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWdth ?? 4.0;

    Path path = Path()
      ..addOval(Rect.fromCircle(center: Offset(x2, x2), radius: x2));

    PathMetric pathMetric = path.computeMetrics().first;

    // Path extractPath = pathMetric.extractPath(
    //     pathMetric.length * (0.5 * (1 - progress)),
    //     pathMetric.length * (0.5 + 0.5 * progress)); // 0.0 -
    print('run1 start---${pathMetric.length * (0.5 * (1 - progress))}');
    // print(
    //     'run1 end---${pathMetric.length * (0.5 + 0.5 * progress)}'); // 399-470
    print('run1 pathMetric.length---${pathMetric.length}'); // 470.47 /4 =117.61

    // Path extractPath = pathMetric.extractPath(353,470); // 0.0 - to 15 paint
    // Path extractPath = pathMetric.extractPath(0, 235.22); // 0.0 -
    Path extractPath = pathMetric.extractPath(0, 470.47 * progress); // 0.0 -

    // Path extractPath = pathMetric.extractPath(
    //     pathMetric.length * (0.5 * (1 - progress)),
    //     pathMetric.length * (0.5 + 0.5 * progress));
    canvas.drawPath(extractPath, paintt);
  }

  @override
  bool shouldRepaint(covariant _MyBorderPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class SquareProgressBar extends StatelessWidget {
  const SquareProgressBar(
      {required this.strokeWdth,
      required this.borderColor,
      required this.borderBgColor,
      required this.progress,
      this.child,
      Key? key})
      : super(key: key);
  final double strokeWdth;
  final List<Color> borderColor;
  final List<Color> borderBgColor;
  final double progress;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
        painter: _MyBorderPainter(
            borderColor: borderBgColor, strokeWdth: strokeWdth, progress: 1.0),
        child: CustomPaint(
          painter: _MyBorderPainter(
            progress: progress,
            borderColor: borderColor,
            strokeWdth: strokeWdth,
          ),
          child: child,
        ));
  }
}
// import 'dart:math';
// import 'dart:ui';

// import 'package:flutter/material.dart';

// class _MyBorderPainter extends CustomPainter {
//   _MyBorderPainter(
//       {required this.progress, required this.borderColor, this.strokeWdth});
//   double progress; // desirable value for corners side
//   double? strokeWdth;
//   Color borderColor;

//   @override
//   void paint(Canvas canvas, Size size) {
//     double x = min(size.height, size.width);
//     double x2 = x / 2;
//     double x4 = x / 4;

//     Paint paintt = new Paint()
//       ..color = progress == 0 ? Colors.transparent : borderColor
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = strokeWdth ?? 4.0;
//     // ..strokeCap = StrokeCap.round;

//     Path path = Path()
//       ..moveTo(x2, x)
//       ..lineTo(x4, x)
//       ..quadraticBezierTo(0, x, 0, x - x4)
//       ..lineTo(0, x4)
//       ..quadraticBezierTo(0, 0, x4, 0)
//       ..lineTo(x - x4, 0)
//       ..quadraticBezierTo(x, 0, x, x4)
//       ..lineTo(x, x - x4)
//       ..quadraticBezierTo(x, x, x - x4, x)
//       ..lineTo(x2, x);

//     PathMetric pathMetric = path.computeMetrics().first;

//     Path extractPath = pathMetric.extractPath(
//         pathMetric.length * (0.5 * (1 - progress)),
//         pathMetric.length * (0.5 + 0.5 * progress));
//     canvas.drawPath(extractPath, paintt);
//   }

//   @override
//   bool shouldRepaint(covariant _MyBorderPainter oldDelegate) {
//     return oldDelegate.progress != progress;
//   }
// }

// class SquareProgressBar extends StatelessWidget {
//   const SquareProgressBar(
//       {required this.strokeWdth,
//       required this.borderColor,
//       this.borderBgColor,
//       required this.progress,
//       this.child,
//       Key? key})
//       : super(key: key);
//   final double strokeWdth;
//   final Color borderColor;
//   final Color? borderBgColor;
//   final double progress;
//   final Widget? child;

//   @override
//   Widget build(BuildContext context) {
//     return CustomPaint(
//         painter: _MyBorderPainter(
//             borderColor: borderBgColor ?? Colors.grey,
//             strokeWdth: strokeWdth,
//             progress: 1.0),
//         child: CustomPaint(
//           painter: _MyBorderPainter(
//             progress: this.progress,
//             borderColor: borderColor,
//             strokeWdth: strokeWdth,
//           ),
//           child: this.child ?? null,
//         ));
//   }
// }
