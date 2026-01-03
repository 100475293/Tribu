import 'package:cloud_firestore/cloud_firestore.dart';

class Expense {
  final String id;
  final String familyId;
  final String description;
  final double amount;
  final String category;
  final DateTime date;
  final String paidByEmail;
  final String paidByName;
  final List<String> participants;

  Expense({
    required this.id,
    required this.familyId,
    required this.description,
    required this.amount,
    this.category = 'Other',
    required this.date,
    required this.paidByEmail,
    required this.paidByName,
    required this.participants,
  });

  // Factory para convertir documentos de Firestore a objetos de Dart
  factory Expense.fromFirestore(DocumentSnapshot doc) {
    // Usamos un mapa para acceder a los campos del documento
    final data = doc.data() as Map<String, dynamic>;
    
    return Expense(
      id: doc.id,
      familyId: data['family_id'] ?? '',
      description: data['description'] ?? '',
      // Conversión segura de num a double para evitar errores de tipo
      amount: (data['amount'] as num?)?.toDouble() ?? 0.0,
      category: data['category'] ?? 'Other',
      // Conversión de Timestamp de Firebase a DateTime de Dart
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      paidByEmail: data['paid_by_email'] ?? '',
      paidByName: data['paid_by_name'] ?? '',
      participants: List<String>.from(data['participants'] ?? []),
    );
  }

  // Método para convertir el objeto a un mapa compatible con Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'family_id': familyId,
      'description': description,
      'amount': amount,
      'category': category,
      'date': Timestamp.fromDate(date),
      'paid_by_email': paidByEmail,
      'paid_by_name': paidByName,
      'participants': participants,
    };
  }
}