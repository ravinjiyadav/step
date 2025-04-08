import 'package:flutter/material.dart';

class GradientTabIndicator extends Decoration {
  final Gradient gradient;

  GradientTabIndicator({required this.gradient});

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _GradientTabIndicatorPainter(gradient: gradient);
  }
}

class _GradientTabIndicatorPainter extends BoxPainter {
  final Gradient gradient;

  _GradientTabIndicatorPainter({required this.gradient});

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final Paint paint = Paint()
      ..shader = gradient.createShader(
        Rect.fromLTWH(offset.dx, offset.dy, configuration.size!.width, 4),
      )
      ..style = PaintingStyle.fill;

    final Rect rect = Rect.fromLTWH(
      offset.dx,
      configuration.size!.height - 4,
      configuration.size!.width,
      4,
    );
    canvas.drawRect(rect, paint);
  }
}
