import 'package:flutter/material.dart';

class EditMemberDialog extends StatefulWidget {
  final dynamic member;
  final bool isAdmin;

  const EditMemberDialog({super.key, required this.member, required this.isAdmin});

  @override
  State<EditMemberDialog> createState() => _EditMemberDialogState();
}

class _EditMemberDialogState extends State<EditMemberDialog> {
  late String _selectedRole;
  late String _selectedEmoji;

  @override
  void initState() {
    super.initState();
    _selectedRole = widget.member['role'];
    _selectedEmoji = widget.member['avatar_emoji'] ?? '👤';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: const Text("Editar Miembro"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            value: _selectedRole,
            decoration: const InputDecoration(labelText: "Rol"),
            items: ["admin", "parent", "child", "grandparent"].map((role) {
              return DropdownMenuItem(value: role, child: Text(role.toUpperCase()));
            }).toList(),
            onChanged: widget.isAdmin ? (val) => setState(() => _selectedRole = val!) : null,
          ),
          const SizedBox(height: 20),
          const Text("Seleccionar Emoji"),
          Wrap(
            spacing: 10,
            children: ['👤', '👩', '👨', '👧', '👦'].map((e) {
              return GestureDetector(
                onTap: () => setState(() => _selectedEmoji = e),
                child: CircleAvatar(
                  backgroundColor: _selectedEmoji == e ? const Color(0xFFFFB4A2) : Colors.grey.shade200,
                  child: Text(e),
                ),
              );
            }).toList(),
          )
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, {'role': _selectedRole, 'emoji': _selectedEmoji}),
          child: const Text("Guardar"),
        ),
      ],
    );
  }
}