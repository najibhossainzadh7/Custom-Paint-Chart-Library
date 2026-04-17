import 'package:flutter/material.dart';
import '../models/chart_data.dart';
import '../custom_paint/chart_painter.dart';

class CustomDonutChart extends StatefulWidget {
  final List<ChartData> data;
  final double size;

  const CustomDonutChart({super.key, required this.data, this.size = 250});

  @override
  State<CustomDonutChart> createState() => _CustomDonutChartState();
}

class _CustomDonutChartState extends State<CustomDonutChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: CustomPaint(
            painter: DonutChartPainter(
              data: widget.data,
              animationValue: _animation.value,
            ),
          ),
        );
      },
    );
  }
}
