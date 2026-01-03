import 'package:cloud_firestore/cloud_firestore.dart';

// Clase de apoyo para los artículos individuales
class ShoppingItem {
  final String name;
  final String? quantity;
  bool completed;
  final String? addedBy;

  ShoppingItem({
    required this.name,
    this.quantity,
    this.completed = false,
    this.addedBy,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'quantity': quantity,
      'completed': completed,
      'added_by': addedBy,
    };
  }

  factory ShoppingItem.fromMap(Map<String, dynamic> map) {
    return ShoppingItem(
      name: map['name'] ?? '',
      quantity: map['quantity'],
      completed: map['completed'] ?? false,
      addedBy: map['added_by'],
    );
  }
}

// Clase principal de la Lista
class ShoppingList {
  final String id;
  final String familyId;
  final String name;
  final List<ShoppingItem> items;

  ShoppingList({
    required this.id,
    required this.familyId,
    required this.name,
    this.items = const [],
  });

  factory ShoppingList.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return ShoppingList(
      id: doc.id,
      familyId: data['family_id'] ?? '',
      name: data['name'] ?? '',
      items: (data['items'] as List? ?? [])
          .map((item) => ShoppingItem.fromMap(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'family_id': familyId,
      'name': name,
      'items': items.map((item) => item.toMap()).toList(),
    };
  }
}