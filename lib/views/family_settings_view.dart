import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FamilySettingsView extends StatefulWidget {
  const FamilySettingsView({super.key});

  @override
  State<FamilySettingsView> createState() => _FamilySettingsViewState();
}

class _FamilySettingsViewState extends State<FamilySettingsView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  // Lista de roles basada en tu código de React
  final List<String> _roles = ["parent", "child", "grandparent", "guardian", "roommate"];

  void _showRoleSelection() {
    String selectedRole = 'parent';
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text("¡Bienvenido a la familia!"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Para que tu familia te reconozca, selecciona tu rol:"),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedRole,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: _roles.map((role) => DropdownMenuItem(
                value: role,
                child: Text(role[0].toUpperCase() + role.substring(1)),
              )).toList(),
              onChanged: (val) => selectedRole = val!,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFA8E6CF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text("Confirmar y Unirse", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 32),
          
          // Cards de Crear y Unirse
          Row(
            children: [
              Expanded(child: _buildActionCard(
                "Crear Familia", 
                Icons.add_home_outlined, 
                const Color(0xFFFFB4A2),
                _nameController,
                "Nombre (ej. Los García)",
                "Crear",
                () => print("Creando familia...")
              )),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildActionCard(
                "Unirse a Familia", 
                Icons.group_add_outlined, 
                const Color(0xFFA8E6CF),
                _codeController,
                "Código de invitación",
                "Unirse",
                _showRoleSelection
              )),
            ],
          ),
          
          const SizedBox(height: 32),
          const Text("Tus Familias", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
          const SizedBox(height: 16),
          
          // Lista de familias (Ejemplo)
          _buildFamilyListItem("Familia Camachos", "ABC123XY"),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 56, height: 56,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFFFFB4A2), Color(0xFFFF9A8B)]),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.people, color: Colors.white, size: 30),
        ),
        const SizedBox(width: 16),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Ajustes de Familia", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
            Text("Gestiona tus grupos y miembros", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, IconData icon, Color color, TextEditingController controller, String hint, String btnText, VoidCallback onAction) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: const Color(0xFFFFF9F5),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: onAction,
              child: Text(btnText, style: const TextStyle(color: Colors.white)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFamilyListItem(String name, String code) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFFFE0D0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Text("Código: $code", style: const TextStyle(color: Colors.grey, fontFamily: 'monospace')),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.copy_rounded, color: Color(0xFFFFB4A2)),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: code));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Código copiado")));
            },
          )
        ],
      ),
    );
  }
}