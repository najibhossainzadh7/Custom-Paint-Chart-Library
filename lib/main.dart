import 'package:flutter/material.dart';
import 'src/models/chart_data.dart';
import 'src/widgets/circular_chart.dart';

void main() => runApp(const AnalyticsApp());

class AnalyticsApp extends StatelessWidget {
  const AnalyticsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const AnalyticsDashboard(),
    );
  }
}

class AnalyticsDashboard extends StatelessWidget {
  const AnalyticsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ChartData> chartData = [
      ChartData(label: "Revenue", value: 45, color: Colors.greenAccent),
      ChartData(label: "Tax", value: 60, color: Colors.redAccent),
      ChartData(label: "Profit", value: 35, color: Colors.blueAccent),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Analytics Library")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Financial Overview",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 50),
            CustomDonutChart(data: chartData),
            const SizedBox(height: 50),
            // Example Legend
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: chartData.map((e) => _buildLegend(e)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(ChartData data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: data.color, radius: 6),
          const SizedBox(width: 5),
          Text(data.label),
        ],
      ),
    );
  }
}
