import 'package:flutter/material.dart';

class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  // Controladores para los campos de texto
  final TextEditingController _nameController = TextEditingController(text: "Mario Salvador");
  final TextEditingController _bioController = TextEditingController(text: "Ingeniero y estudiante de ADE.");
  
  // Estados para los switches de notificaciones
  bool _allNotifications = true;
  bool _calendarAlerts = true;
  bool _expenseAlerts = true;
  String _language = 'es';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            _buildHeader(),
            const TabBar(
              isScrollable: true,
              indicatorColor: Color(0xFFFFB4A2),
              labelColor: Color(0xFF4A4A4A),
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(icon: Icon(Icons.person_outline), text: "Perfil"),
                Tab(icon: Icon(Icons.group_outlined), text: "Familias"),
                Tab(icon: Icon(Icons.notifications_none), text: "Notificaciones"),
                Tab(icon: Icon(Icons.security), text: "Seguridad"),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildProfileTab(),
                  _buildFamiliesTab(),
                  _buildNotificationsTab(),
                  _buildSecurityTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Stack(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFFFFB4A2),
                child: Text("M", style: TextStyle(fontSize: 40, color: Colors.white)),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: const Color(0xFFFF9A8B),
                  child: IconButton(
                    icon: const Icon(Icons.camera_alt, size: 18, color: Colors.white),
                    onPressed: () {},
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("¡Hola, Mario!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("Gestiona tu cuenta y preferencias", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          _buildTextField("Nombre Completo", _nameController),
          const SizedBox(height: 16),
          _buildTextField("Email", TextEditingController(text: "msalvador441@gmail.com"), enabled: false),
          const SizedBox(height: 16),
          _buildTextField("Bio", _bioController, maxLines: 3),
          const SizedBox(height: 24),
          _buildLanguageSelector(),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFB4A2),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () {},
              child: const Text("Guardar Cambios", style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsTab() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildSwitchTile("Habilitar todas", _allNotifications, (val) => setState(() => _allNotifications = val)),
        _buildSwitchTile("Alertas de Calendario", _calendarAlerts, (val) => setState(() => _calendarAlerts = val)),
        _buildSwitchTile("Alertas de Gastos", _expenseAlerts, (val) => setState(() => _expenseAlerts = val)),
      ],
    );
  }

  Widget _buildFamiliesTab() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildFamilyCard("Familia Camachos", "Admin", true),
        const SizedBox(height: 12),
        _buildFamilyCard("Piso Estudiantes", "Roommate", false),
      ],
    );
  }

  Widget _buildSecurityTab() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text("Cerrar Sesión"),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text("Eliminar Cuenta", style: TextStyle(color: Colors.red)),
            subtitle: const Text("Esta acción no se puede deshacer"),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  // Widgets auxiliares de UI
  Widget _buildTextField(String label, TextEditingController controller, {bool enabled = true, int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          enabled: enabled,
          maxLines: maxLines,
          decoration: InputDecoration(
            filled: true,
            fillColor: enabled ? Colors.white : Colors.grey[100],
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: const Color(0xFFFFF9F5), borderRadius: BorderRadius.circular(16)),
      child: SwitchListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        value: value,
        activeColor: const Color(0xFFFFB4A2),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildFamilyCard(String name, String role, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isActive ? const Color(0xFFFFB4A2) : Colors.transparent),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text("Rol: $role", style: const TextStyle(color: Colors.grey)),
            ],
          ),
          isActive 
            ? const Chip(label: Text("Activa"), backgroundColor: Color(0xFFFFF1EE))
            : OutlinedButton(onPressed: () {}, child: const Text("Cambiar")),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector() {
    return Row(
      children: [
        const Text("Idioma: ", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(width: 12),
        ChoiceChip(
          label: const Text("Español"),
          selected: _language == 'es',
          onSelected: (_) => setState(() => _language = 'es'),
        ),
        const SizedBox(width: 8),
        ChoiceChip(
          label: const Text("English"),
          selected: _language == 'en',
          onSelected: (_) => setState(() => _language = 'en'),
        ),
      ],
    );
  }
}