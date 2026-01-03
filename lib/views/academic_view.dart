import 'package:flutter/material.dart';

class AcademicView extends StatelessWidget {
  const AcademicView({super.key});

  @override
  Widget build(BuildContext context) {
    // Definición de las secciones académicas basada en tu JSON de React
    final List<Map<String, dynamic>> academicSections = [
      {
        'title': 'Notas',
        'icon': Icons.description_outlined,
        'color': [const Color(0xFFFFB4A2), const Color(0xFFFF9A8B)],
        'desc': 'Visualización de calificaciones y progreso académico.'
      },
      {
        'title': 'Horarios',
        'icon': Icons.calendar_month_outlined,
        'color': [const Color(0xFFA8E6CF), const Color(0xFF88D8B0)],
        'desc': 'Consulta las clases y horarios semanales.'
      },
      {
        'title': 'Exámenes',
        'icon': Icons.assignment_outlined,
        'color': [const Color(0xFFE0BBE4), const Color(0xFFD4A5D4)],
        'desc': 'Fechas próximas y gestión de estudio.'
      },
      {
        'title': 'Comedor',
        'icon': Icons.restaurant_outlined,
        'color': [const Color(0xFFFFD4A3), const Color(0xFFFFC078)],
        'desc': 'Menú semanal y gestión de alergias.'
      },
      {
        'title': 'Actividades',
        'icon': Icons.emoji_events_outlined,
        'color': [const Color(0xFFA2D2FF), const Color(0xFF7CB9E8)],
        'desc': 'Extraescolares y eventos deportivos.'
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Académico
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFB4A2), Color(0xFFFF9A8B)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.school, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 16),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Académico',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A4A4A),
                    ),
                  ),
                  Text(
                    'Seguimiento escolar y extraescolar',
                    style: TextStyle(color: Color(0xFF6B6B6B)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Grid de secciones
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1, // En móvil se ve mejor en lista
              mainAxisSpacing: 16,
              childAspectRatio: 1.8,
            ),
            itemCount: academicSections.length,
            itemBuilder: (context, index) {
              final section = academicSections[index];
              return _buildAcademicCard(section);
            },
          ),

          const SizedBox(height: 32),

          // Tarjeta de Integración Futura
          _buildIntegrationInfo(),
        ],
      ),
    );
  }

  Widget _buildAcademicCard(Map<String, dynamic> section) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFFFE0D0), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: section['color']),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: (section['color'] as List<Color>)[0].withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Icon(section['icon'], color: Colors.white, size: 28),
          ),
          const Spacer(),
          Text(
            section['title'],
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A4A4A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            section['desc'],
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B6B6B)),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline, size: 14, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  'Próximamente',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntegrationInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFFFE0D0), width: 2),
      ),
      child: const Column(
        children: [
          Icon(Icons.school_outlined, size: 48, color: Color(0xFFFFB4A2)),
          SizedBox(height: 16),
          Text(
            'Conexión con Centros',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A4A4A),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Estamos trabajando para permitir la sincronización automática con plataformas como Alexia, Educamos o Google Classroom.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF6B6B6B)),
          ),
        ],
      ),
    );
  }
}