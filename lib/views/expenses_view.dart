import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/expense_service.dart';
import '../widgets/expenses/balance_summary.dart';
import '../widgets/expenses/debt_list.dart';
import '../widgets/expenses/expense_charts.dart';
import '../widgets/expenses/expense_form.dart';
import '../widgets/expenses/recent_transactions.dart';

class ExpensesView extends StatefulWidget {
  const ExpensesView({super.key});

  @override
  State<ExpensesView> createState() => _ExpensesViewState();
}

class _ExpensesViewState extends State<ExpensesView> {
  final ExpenseService _expenseService = ExpenseService();
  
  // ID de tu familia copiado de Firebase
  final String familyId = "5zEHZsundaoIJ6JNa69M"; 

  // Mantenemos la lista de miembros para el formulario por ahora
  final List<Map<String, dynamic>> _familyMembers = [
    {'name': 'Mario', 'email': 'mario@email.com'},
    {'name': 'Papá', 'email': 'papa@email.com'},
    {'name': 'Mamá', 'email': 'mama@email.com'},
  ];

  // Nueva lógica de balance adaptada al modelo Expense
  List<Map<String, dynamic>> _calculateBalances(List<Expense> expenses) {
    Map<String, double> totals = {
      for (var m in _familyMembers) m['name']: 0.0
    };

    for (var expense in expenses) {
      double amount = expense.amount;
      String payer = expense.paidByName;
      
      if (expense.participants.isEmpty) continue;
      
      double splitAmount = amount / expense.participants.length;

      // Al que paga se le abona el total
      totals[payer] = (totals[payer] ?? 0) + amount;

      // A cada participante (incluyendo al pagador) se le resta su parte
      // Nota: En Firebase guardaste emails en participants, aquí comparamos por lógica simple
      for (var m in _familyMembers) {
        if (expense.participants.contains(m['email'])) {
          totals[m['name']] = (totals[m['name']] ?? 0) - splitAmount;
        }
      }
    }

    return totals.entries.map((e) => {'name': e.key, 'balance': e.value}).toList();
  }

  void _openAddExpenseForm() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ExpenseForm(
        familyMembers: _familyMembers,
        onSave: (data) async {
          // Creamos el objeto con el modelo para subirlo a Firestore
          final newExpense = Expense(
            id: '', // Firestore genera el ID automático
            familyId: familyId,
            description: data['description'],
            amount: data['amount'],
            category: 'Otros',
            date: DateTime.now(),
            paidByEmail: data['paid_by_email'],
            paidByName: _familyMembers.firstWhere((m) => m['email'] == data['paid_by_email'])['name'],
            participants: _familyMembers.map((m) => m['email'] as String).toList(),
          );

          await _expenseService.addExpense(familyId, newExpense); //
          if (mounted) Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Usamos StreamBuilder para escuchar cambios en tiempo real
    return StreamBuilder<List<Expense>>(
      stream: _expenseService.getExpenses(familyId),
      builder: (context, snapshot) {
        if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final List<Expense> expenses = snapshot.data ?? [];
        final balances = _calculateBalances(expenses);

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                BalanceSummary(balances: balances),
                const SizedBox(height: 20),
                DebtList(balances: List.from(balances.map((e) => Map.from(e)))),
                const SizedBox(height: 20),
                // Convertimos los objetos Expense a Map para compatibilidad temporal con tus gráficos
                ExpenseCharts(expenses: expenses.map((e) => e.toFirestore()).toList()),
                const SizedBox(height: 20),
                RecentTransactions(
                  expenses: expenses.map((e) => e.toFirestore()).toList(),
                  onEdit: (e) {},
                  onDelete: (id) => _expenseService.deleteExpense(familyId, id),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _openAddExpenseForm,
            label: const Text("Añadir Gasto", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            icon: const Icon(Icons.add_card, color: Colors.white),
            backgroundColor: const Color(0xFF4682B4),
          ),
        );
      },
    );
  }
}