import 'dart:math';
import 'package:flutter/material.dart';
import '../models/chart_data.dart';

class DonutChartPainter extends CustomPainter {
  final List<ChartData> data;
  final double animationValue;
  final double strokeWidth;

  DonutChartPainter({
    required this.data,
    required this.animationValue,
    this.strokeWidth = 40.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2) - (strokeWidth / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    double startAngle = -pi / 2; // Start from top
    final totalValue = data.fold<double>(0, (sum, item) => sum + item.value);

    for (var item in data) {
      // Calculate the portion of the circle
      final sweepAngle = (item.value / totalValue) * 2 * pi * animationValue;

      final paint = Paint()
        ..color = item.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round; // Rounded edges for modern UI

      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant DonutChartPainter oldDelegate) =>
      oldDelegate.animationValue != animationValue;
}
