import 'package:cloud_firestore/cloud_firestore.dart';

class Family {
  final String id;
  final String name;
  final String? description;
  final String? profileImage;
  final String color;
  final String? inviteCode;

  Family({
    required this.id,
    required this.name,
    this.description,
    this.profileImage,
    this.color = '#FFB4A2', // Color por defecto de tu JSON
    this.inviteCode,
  });

  // Convierte un documento de Firebase a un objeto de nuestra clase
  factory Family.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return Family(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'],
      profileImage: data['profile_image'],
      color: data['color'] ?? '#FFB4A2',
      inviteCode: data['invite_code'],
    );
  }

  // Convierte el objeto a JSON para guardarlo en Firebase
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'profile_image': profileImage,
      'color': color,
      'invite_code': inviteCode,
    };
  }
}