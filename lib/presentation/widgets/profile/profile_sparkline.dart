import 'dart:math' as math;

import 'package:flutter/material.dart';

class ProfileSparkline extends StatelessWidget {
  const ProfileSparkline({
    super.key,
    required this.color,
    required this.points,
    this.fill = false,
    this.height = 36,
  });

  final Color color;
  final List<double> points;
  final bool fill;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _SparklinePainter(
          color: color,
          points: points,
          fill: fill,
        ),
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter({
    required this.color,
    required this.points,
    required this.fill,
  });

  final Color color;
  final List<double> points;
  final bool fill;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final minY = points.reduce(math.min);
    final maxY = points.reduce(math.max);
    final range = (maxY - minY).abs() < 0.001 ? 1.0 : maxY - minY;

    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final x = i / (points.length - 1) * size.width;
      final normalized = (points[i] - minY) / range;
      final y = size.height - (normalized * (size.height - 4)) - 2;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    if (fill) {
      final fillPath = Path.from(path)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      canvas.drawPath(
        fillPath,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              color.withValues(alpha: 0.25),
              color.withValues(alpha: 0.02),
            ],
          ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
      );
    }

    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.fill != fill ||
        oldDelegate.points != points;
  }
}

class ProfileWeekBarChart extends StatelessWidget {
  const ProfileWeekBarChart({
    super.key,
    required this.values,
    required this.labels,
    this.highlightIndex = 2,
  });

  final List<double> values;
  final List<String> labels;
  final int highlightIndex;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < values.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            height: constraints.maxHeight * values[i],
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: i == highlightIndex
                                  ? const Color(0xFF006B3E)
                                  : const Color(0xFFB8DFC8),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    labels[i],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: i == highlightIndex
                          ? const Color(0xFF006B3E)
                          : const Color(0xFF8E8E93),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
