import 'package:cloud_firestore/cloud_firestore.dart';

class FamilyInvite {
  final String id;
  final String familyId;
  final String invitedEmail;
  final String invitedBy;
  final String status;
  final String role;
  final DateTime createdAt;

  FamilyInvite({
    required this.id,
    required this.familyId,
    required this.invitedEmail,
    required this.invitedBy,
    this.status = 'pending',
    this.role = 'parent',
    required this.createdAt,
  });

  factory FamilyInvite.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return FamilyInvite(
      id: doc.id,
      familyId: data['family_id'] ?? '',
      invitedEmail: data['invited_email'] ?? '',
      invitedBy: data['invited_by'] ?? '',
      status: data['status'] ?? 'pending',
      role: data['role'] ?? 'parent',
      createdAt: (data['created_at'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'family_id': familyId,
      'invited_email': invitedEmail,
      'invited_by': invitedBy,
      'status': status,
      'role': role,
      'created_at': FieldValue.serverTimestamp(),
    };
  }
}