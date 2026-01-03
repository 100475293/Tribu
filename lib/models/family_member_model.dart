import 'package:cloud_firestore/cloud_firestore.dart';

class FamilyMember {
  final String id;
  final String familyId;
  final String userEmail;
  final String userName;
  final String role;
  final String? color;
  final String avatarEmoji;
  final double? age;
  final String? bio;

  FamilyMember({
    required this.id,
    required this.familyId,
    required this.userEmail,
    required this.userName,
    this.role = 'parent',
    this.color,
    this.avatarEmoji = '👤',
    this.age,
    this.bio,
  });

  factory FamilyMember.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return FamilyMember(
      id: doc.id,
      familyId: data['family_id'] ?? '',
      userEmail: data['user_email'] ?? '',
      userName: data['user_name'] ?? '',
      role: data['role'] ?? 'parent',
      color: data['color'],
      avatarEmoji: data['avatar_emoji'] ?? '👤',
      age: data['age']?.toDouble(),
      bio: data['bio'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'family_id': familyId,
      'user_email': userEmail,
      'user_name': userName,
      'role': role,
      'color': color,
      'avatar_emoji': avatarEmoji,
      'age': age,
      'bio': bio,
    };
  }
}