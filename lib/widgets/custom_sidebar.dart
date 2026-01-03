import 'package:flutter/material.dart';

class CustomSidebar extends StatelessWidget {
  // Función para comunicar el cambio de pestaña al MainLayout
  final Function(int) onNavigate;

  const CustomSidebar({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFFFF9F5), // Color crema de fondo
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _buildMenuItem(context, Icons.home_outlined, "Inicio", 0),
                _buildMenuItem(context, Icons.calendar_today_outlined, "Calendario", 1),
                _buildMenuItem(context, Icons.account_balance_outlined, "Gastos", 2),
                _buildMenuItem(context, Icons.shopping_cart_outlined, "Compras", 3),
                _buildMenuItem(context, Icons.school_outlined, "Académico", 4),
                const SizedBox(height: 20),
                
                // Botón destacado para el Asistente de IA
                _buildAIButton(context),
                
                const SizedBox(height: 20),
                const Divider(color: Color(0xFFFFE0D0), thickness: 1),
                
                // Botones de configuración inferior
                _buildMenuItem(context, Icons.settings_outlined, "Gestión Familiar", 6),
                _buildMenuItem(context, Icons.person_add_alt_1_outlined, "Unirse/Crear Familia", 7),
              ],
            ),
          ),
          // Footer interactivo que lleva al Perfil de Usuario
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, bottom: 20, left: 20, right: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFFFE0D0), width: 2)),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFFFB4A2), Color(0xFFFF9A8B)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.people, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Familia Camachos", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Text("Tu centro familiar", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String title, int index) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Icon(icon, color: const Color(0xFF4A4A4A)),
        title: Text(
          title, 
          style: const TextStyle(color: Color(0xFF4A4A4A), fontWeight: FontWeight.w500)
        ),
        onTap: () => onNavigate(index),
      ),
    );
  }

  Widget _buildAIButton(BuildContext context) {
    return InkWell(
      onTap: () => onNavigate(5), // Índice 5 para el Asistente de IA
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFFE0BBE4), Color(0xFFD4A5D4)]),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE0BBE4).withOpacity(0.4), 
              blurRadius: 10, 
              offset: const Offset(0, 4)
            )
          ],
        ),
        child: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Colors.white),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Asistente de IA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text("Sugerencias inteligentes", style: TextStyle(color: Colors.white70, fontSize: 10)),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return InkWell(
      onTap: () => onNavigate(8), // Índice 8 para el Perfil de Usuario
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFFFE0D0), width: 2)),
        ),
        child: const Row(
          children: [
            CircleAvatar(
              backgroundColor: Color(0xFFFFB4A2),
              child: Text("M", style: TextStyle(color: Colors.white)),
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Mario Salvador", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("msalvador441@gmail.com", style: TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
            Spacer(),
            Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}