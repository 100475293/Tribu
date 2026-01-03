import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/expense_model.dart';

class ExpenseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Obtener gastos en tiempo real
  Stream<List<Expense>> getExpenses(String familyId) {
    return _db
        .collection('families')
        .doc(familyId)
        .collection('expenses')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Expense.fromFirestore(doc)).toList());
  }

  // Guardar un gasto nuevo
  Future<void> addExpense(String familyId, Expense expense) {
    return _db
        .collection('families')
        .doc(familyId)
        .collection('expenses')
        .add(expense.toFirestore());
  }

  // MÉTODO AÑADIDO: Borrar un gasto de la nube
  Future<void> deleteExpense(String familyId, String expenseId) {
    return _db
        .collection('families')
        .doc(familyId)
        .collection('expenses')
        .doc(expenseId)
        .delete();
  }
}