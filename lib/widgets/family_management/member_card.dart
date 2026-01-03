import 'package:flutter/material.dart';

class MemberCard extends StatelessWidget {
  final dynamic member;
  final bool isCurrentUser;
  final bool isAdmin;

  const MemberCard({
    super.key,
    required this.member,
    required this.isCurrentUser,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    final color = Color(int.parse(member['color'].replaceFirst('#', '0xFF')));
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
            child: Center(child: Text(member['avatar_emoji'] ?? '👤', style: const TextStyle(fontSize: 24))),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member['user_name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(member['role'].toString().toUpperCase(), style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          if (isAdmin || isCurrentUser)
            IconButton(icon: const Icon(Icons.edit_outlined, size: 20), onPressed: () {}),
          if (isAdmin && !isCurrentUser)
            IconButton(icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20), onPressed: () {}),
        ],
      ),
    );
  }
}