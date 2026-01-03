import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos los "tiles" o tarjetas de acceso rápido
    final List<Map<String, dynamic>> tiles = [
      {
        'title': 'Calendario',
        'icon': Icons.calendar_today_outlined,
        'color': [const Color(0xFFFFB4A2), const Color(0xFFFF9A8B)],
        'index': 1
      },
      {
        'title': 'Gastos',
        'icon': Icons.account_balance_outlined,
        'color': [const Color(0xFFA8E6CF), const Color(0xFF88D8B0)],
        'index': 2
      },
      {
        'title': 'Compras',
        'icon': Icons.shopping_cart_outlined,
        'color': [const Color(0xFFA2D2FF), const Color(0xFF7CB9E8)],
        'index': 3
      },
      {
        'title': 'Académico',
        'icon': Icons.school_outlined,
        'color': [const Color(0xFFFFD4A3), const Color(0xFFFFC078)],
        'index': 4
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Saludo de bienvenida
          const Text(
            "¡Hola, Mario! 👋",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A4A4A),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Bienvenido de nuevo a la Familia Camachos",
            style: TextStyle(fontSize: 16, color: Color(0xFF6B6B6B)),
          ),
          const SizedBox(height: 32),

          // Grid de accesos rápidos
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.1,
            ),
            itemCount: tiles.length,
            itemBuilder: (context, index) {
              return _buildTile(tiles[index]);
            },
          ),
          const SizedBox(height: 32),

          // Sección de Próximos Eventos
          const Text(
            "Próximos Eventos",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A4A4A),
            ),
          ),
          const SizedBox(height: 16),
          
          // Tarjeta de ejemplo de evento
          _buildEventCard(
            "Cena familiar",
            "Hoy a las 21:00",
            const Color(0xFFFFB4A2),
          ),
          const SizedBox(height: 12),
          _buildEventCard(
            "Reunión Colegio",
            "Mañana a las 17:00",
            const Color(0xFFA78BFA),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(Map<String, dynamic> tile) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFFFE0D0), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: tile['color']),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(tile['icon'], color: Colors.white, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            tile['title'],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A4A4A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(String title, String time, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFFFE0D0), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A)),
              ),
              Text(
                time,
                style: const TextStyle(fontSize: 12, color: Color(0xFF6B6B6B)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}