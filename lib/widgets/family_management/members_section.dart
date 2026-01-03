import 'package:flutter/material.dart';
import 'member_card.dart';

class MembersSection extends StatelessWidget {
  final List<dynamic> familyMembers;
  final String currentUserEmail;
  final bool isAdmin;

  const MembersSection({
    super.key,
    required this.familyMembers,
    required this.currentUserEmail,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    // Agrupamos miembros por rol (Lógica de ADE para organización visual)
    final admins = familyMembers.where((m) => m['role'] == 'admin').toList();
    final parents = familyMembers.where((m) => m['role'] == 'parent').toList();
    final others = familyMembers.where((m) => !['admin', 'parent'].contains(m['role'])).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRoleSummary(),
        const SizedBox(height: 24),
        if (admins.isNotEmpty) ...[
          _buildRoleHeader("👑 Administradores"),
          ...admins.map((m) => MemberCard(member: m, isCurrentUser: m['user_email'] == currentUserEmail, isAdmin: isAdmin)),
        ],
        if (parents.isNotEmpty) ...[
          _buildRoleHeader("👨‍👩‍👧 Padres"),
          ...parents.map((m) => MemberCard(member: m, isCurrentUser: m['user_email'] == currentUserEmail, isAdmin: isAdmin)),
        ],
        if (others.isNotEmpty) ...[
          _buildRoleHeader("👥 Otros Miembros"),
          ...others.map((m) => MemberCard(member: m, isCurrentUser: m['user_email'] == currentUserEmail, isAdmin: isAdmin)),
        ],
      ],
    );
  }

  Widget _buildRoleHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildRoleSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(24)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildSummaryItem("Total", "${familyMembers.length}"),
          _buildSummaryItem("Admins", "${familyMembers.where((m) => m['role'] == 'admin').length}"),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
        Text(label, style: const TextStyle(color: Colors.green, fontSize: 12)),
      ],
    );
  }
}