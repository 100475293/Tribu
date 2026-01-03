import 'package:flutter/material.dart';

class FamilyProfile extends StatefulWidget {
  final dynamic family;
  final bool isAdmin;

  const FamilyProfile({super.key, required this.family, required this.isAdmin});

  @override
  State<FamilyProfile> createState() => _FamilyProfileState();
}

class _FamilyProfileState extends State<FamilyProfile> {
  late TextEditingController _nameController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.family['name']);
    _descController = TextEditingController(text: widget.family['description'] ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFFFE0D0), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Perfil de la Familia", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Center(
            child: Stack(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFFFFB4A2),
                  child: Text("👨‍👩‍👧‍👦", style: TextStyle(fontSize: 40)),
                ),
                if (widget.isAdmin)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      child: IconButton(icon: const Icon(Icons.camera_alt, size: 18), onPressed: () {}),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _nameController,
            enabled: widget.isAdmin,
            decoration: const InputDecoration(labelText: "Nombre de la Familia"),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _descController,
            enabled: widget.isAdmin,
            maxLines: 3,
            decoration: const InputDecoration(labelText: "Descripción o Lema"),
          ),
          const SizedBox(height: 24),
          if (widget.isAdmin)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.save),
                label: const Text("Guardar Cambios"),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFB4A2), foregroundColor: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}