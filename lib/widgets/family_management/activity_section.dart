import 'package:flutter/material.dart';

class ActivitySection extends StatelessWidget {
  final List<dynamic> familyMembers;
  final String familyId;
  final List<dynamic> tasks; // Estos vendrán de tu Provider o Firestore
  final List<dynamic> events;

  const ActivitySection({
    super.key,
    required this.familyMembers,
    required this.familyId,
    this.tasks = const [],
    this.events = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildOverviewCard(),
        const SizedBox(height: 24),
        ...familyMembers.map((member) => _buildMemberStatsCard(member)),
      ],
    );
  }

  Widget _buildOverviewCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.blue.shade100, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem("Tareas", "${tasks.length}", Colors.green),
          _buildStatItem("Eventos", "${events.length}", Colors.blue),
          _buildStatItem("Ratio", "${_calculateOverallRate()}%", Colors.purple),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  int _calculateOverallRate() {
    if (tasks.isEmpty) return 0;
    final completed = tasks.where((t) => t['status'] == 'completed').length;
    return ((completed / tasks.length) * 100).round();
  }

  Widget _buildMemberStatsCard(dynamic member) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(int.parse(member['color'].replaceFirst('#', '0xFF'))),
          child: Text(member['avatar_emoji'] ?? '👤'),
        ),
        title: Text(member['user_name'], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Rol: ${member['role']}"),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}