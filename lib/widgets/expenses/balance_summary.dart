import 'package:flutter/material.dart';

class BalanceSummary extends StatelessWidget {
  final List<dynamic> balances;

  const BalanceSummary({super.key, required this.balances});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFE0F2F1), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Saldos Globales", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 2,
            ),
            itemCount: balances.length,
            itemBuilder: (context, index) {
              final item = balances[index];
              final bool isPositive = item['balance'] >= 0;
              return Container(
                decoration: BoxDecoration(
                  color: isPositive ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isPositive ? Colors.green.shade200 : Colors.red.shade200),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    Text("${item['balance'].toStringAsFixed(2)} €", 
                      style: TextStyle(fontWeight: FontWeight.bold, color: isPositive ? Colors.green.shade700 : Colors.red.shade700)),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}