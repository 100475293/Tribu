import 'package:flutter/material.dart';

class AIAssistantView extends StatefulWidget {
  const AIAssistantView({super.key});

  @override
  State<AIAssistantView> createState() => _AIAssistantViewState();
}

class _AIAssistantViewState extends State<AIAssistantView> {
  final TextEditingController _promptController = TextEditingController();
  bool _isLoading = false;
  String? _response;

  // Acciones rápidas (Traducción de quickActions)
  final List<Map<String, dynamic>> _quickActions = [
    {
      'title': 'Plan semanal',
      'icon': Icons.calendar_today,
      'color': [const Color(0xFFFFB4A2), const Color(0xFFFF9A8B)],
      'prompt': '¿Qué tenemos planeado para esta semana?'
    },
    {
      'title': 'Lista compra',
      'icon': Icons.shopping_cart_outlined,
      'color': [const Color(0xFFA2D2FF), const Color(0xFF7CB9E8)],
      'prompt': 'Genera una lista de la compra para una cena saludable.'
    },
    {
      'title': 'Ideas actividad',
      'icon': Icons.lightbulb_outline,
      'color': [const Color(0xFFE0BBE4), const Color(0xFFD4A5D4)],
      'prompt': 'Danos ideas de actividades para hacer en familia este finde.'
    },
  ];

  void _handleAsk() async {
    if (_promptController.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _response = null;
    });

    // Simulamos la llamada a la IA (Próximamente conectaremos con Gemini/OpenAI)
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _response = "¡Hola Mario! He revisado tu calendario y parece que tienes el miércoles libre. Te sugiero organizar esa cena saludable que mencionaste. ¿Quieres que añada los ingredientes a la lista de la compra?";
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          // Header
          Center(
            child: Column(
              children: [
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFC5A3FF), Color(0xFFA78BFA)]),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(Icons.auto_awesome, color: Colors.white, size: 40),
                ),
                const SizedBox(height: 16),
                const Text('Asistente de IA', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
                const Text('Tu apoyo inteligente para la familia', style: TextStyle(color: Color(0xFF6B6B6B))),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Quick Actions Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 2.5,
            ),
            itemCount: _quickActions.length,
            itemBuilder: (context, index) {
              final action = _quickActions[index];
              return InkWell(
                onTap: () => _promptController.text = action['prompt'],
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFF3E8FF), width: 2),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: action['color']),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(action['icon'], color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(action['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),

          // Input Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.05), blurRadius: 20)],
            ),
            child: Column(
              children: [
                TextField(
                  controller: _promptController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'Pregúntame lo que necesites...',
                    border: InputBorder.none,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleAsk,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA78BFA),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: _isLoading 
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [Icon(Icons.send, color: Colors.white), SizedBox(width: 8), Text('Preguntar', style: TextStyle(color: Colors.white, fontSize: 16))],
                        ),
                  ),
                )
              ],
            ),
          ),

          // Response Area
          if (_response != null) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFF3E8FF), width: 2),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.auto_awesome, color: Color(0xFFA78BFA)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(_response!, style: const TextStyle(color: Color(0xFF4A4A4A)))),
                ],
              ),
            ),
          ]
        ],
      ),
    );
  }
}