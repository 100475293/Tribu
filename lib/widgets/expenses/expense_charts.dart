import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ExpenseCharts extends StatelessWidget {
  final List<dynamic> expenses;

  const ExpenseCharts({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    // Lógica para agrupar por categoría (similar a tu reduce en JS)
    Map<String, double> dataByCategory = {};
    for (var expense in expenses) {
      String cat = expense['category'] ?? 'Otros';
      dataByCategory[cat] = (dataByCategory[cat] ?? 0) + (expense['amount'] as double);
    }

    List<Color> colors = [Colors.blue, Colors.green, Colors.orange, Colors.purple, Colors.red];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFE1F5FE), width: 2),
      ),
      child: Column(
        children: [
          const Text("Gastos por Categoría", 
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: dataByCategory.entries.map((entry) {
                  int index = dataByCategory.keys.toList().indexOf(entry.key);
                  return PieChartSectionData(
                    color: colors[index % colors.length],
                    value: entry.value,
                    title: '${entry.key}\n${entry.value.toStringAsFixed(0)}€',
                    radius: 50,
                    titleStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}