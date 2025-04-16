import 'package:flutter/material.dart';

class GradientTabIndicator extends Decoration {
  final Gradient gradient;
  final double indicatorHeight;

  const GradientTabIndicator({
    required this.gradient,
    this.indicatorHeight = 3.0, // set thin height here
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _GradientPainter(this);
  }
}

class _GradientPainter extends BoxPainter {
  final GradientTabIndicator decoration;

  _GradientPainter(this.decoration);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Paint paint = Paint()
      ..shader = decoration.gradient.createShader(
        Rect.fromLTWH(
          offset.dx,
          configuration.size!.height - decoration.indicatorHeight,
          configuration.size!.width,
          decoration.indicatorHeight,
        ),
      );

    final Rect rect = Rect.fromLTWH(
      offset.dx,
      offset.dy + configuration.size!.height - decoration.indicatorHeight,
      configuration.size!.width,
      decoration.indicatorHeight,
    );

    canvas.drawRect(rect, paint);
  }
}
