import 'dart:math';
import 'package:flutter/material.dart';

class MyPainter extends CustomPainter {
  Color lineColor;
  // Color completeColor;
  List<Color> completeColor;
  double completePercent;
  double width;
  MyPainter(
      {this.lineColor = Colors.amber,
      // this.completeColor = Colors.blueAccent,
      required this.completeColor,
      required this.completePercent,
      this.width = 8.0});
  @override
  void paint(Canvas canvas, Size size) {
    Paint line = Paint()
      ..color = lineColor
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = min(size.width / 2, size.height / 2);

    Paint complete = Paint()
      ..shader = LinearGradient(
        colors: completeColor,
      ).createShader(
        Rect.fromCircle(center: center, radius: radius),
      )
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;

    canvas.drawCircle(center, radius, line);
    double arcAngle = 2 * pi * (completePercent / 100);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2,
        arcAngle, false, complete);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
// import 'dart:math';
// import 'package:flutter/material.dart';
//
// class MyPainter extends CustomPainter {
//   Color lineColor;
//   List<Color> completeColor;
//   double completePercent;
//   double width;
//
//   MyPainter({
//     this.lineColor = Colors.amber,
//     required this.completeColor,
//     required this.completePercent,
//     this.width = 8.0,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     Paint line = Paint()
//       ..color = lineColor
//       ..strokeCap = StrokeCap.round
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = width;
//
//     Offset center = Offset(size.width / 2, size.height / 2);
//     double radius = min(size.width / 2, size.height / 2);
//
//     // Calculate the start and end points for the linear gradient along the arc
//     Offset startPoint = Offset(center.dx, center.dy - radius);
//     Offset endPoint = Offset(
//       center.dx + radius * cos(2 * pi * (completePercent / 100) - pi / 2),
//       center.dy + radius * sin(2 * pi * (completePercent / 100) - pi / 2),
//     );
//
//     Paint complete = Paint()
//       ..shader = LinearGradient(
//         colors: completeColor,
//         begin: Alignment.topCenter,
//         end: Alignment.bottomCenter,
//       ).createShader(
//         Rect.fromPoints(startPoint, endPoint),
//       )
//       ..strokeCap = StrokeCap.round
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = width;
//
//     // Draw the background circle
//     canvas.drawCircle(center, radius, line);
//
//     // Draw the gradient progress arc
//     double arcAngle = 2 * pi * (completePercent / 100);
//     canvas.drawArc(
//       Rect.fromCircle(center: center, radius: radius),
//       -pi / 2,
//       arcAngle,
//       false,
//       complete,
//     );
//   }
//
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) {
//     return true;
//   }
// }
