import 'package:flutter/material.dart';

class DebtList extends StatelessWidget {
  final List<dynamic> balances;

  const DebtList({super.key, required this.balances});

  List<Map<String, dynamic>> _calculateDebts() {
    // Clonamos para no modificar el estado original
    var debtors = balances.where((b) => b['balance'] < -0.01).toList();
    var creditors = balances.where((b) => b['balance'] > 0.01).toList();
    List<Map<String, dynamic>> transactions = [];

    int i = 0, j = 0;
    while (i < debtors.length && j < creditors.length) {
      double amount = (-debtors[i]['balance'] < creditors[j]['balance']) 
          ? -debtors[i]['balance'] 
          : creditors[j]['balance'].toDouble();

      transactions.add({
        'from': debtors[i]['name'],
        'to': creditors[j]['name'],
        'amount': amount,
      });

      // Actualizamos saldos temporales
      debtors[i]['balance'] += amount;
      creditors[j]['balance'] -= amount;

      if (debtors[i]['balance'].abs() < 0.01) i++;
      if (creditors[j]['balance'].abs() < 0.01) j++;
    }
    return transactions;
  }

  @override
  Widget build(BuildContext context) {
    final debts = _calculateDebts();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFE1F5FE), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("¿Quién debe a quién?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          if (debts.isEmpty)
            const Center(child: Text("¡Todo al día!", style: TextStyle(color: Colors.grey)))
          else
            ...debts.map((d) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                children: [
                  Text(d['from'], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent)),
                  const Icon(Icons.arrow_right_alt, color: Colors.grey),
                  Text(d['to'], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  const Spacer(),
                  Text("${d['amount'].toStringAsFixed(2)} €", style: const TextStyle(fontWeight: FontWeight.w900)),
                ],
              ),
            )),
        ],
      ),
    );
  }
}