import 'package:flutter/material.dart';

class UserNotRegisteredError extends StatelessWidget {
  const UserNotRegisteredError({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFF8FAFC)], // slate-50
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 400),
              padding: const EdgeInsets.all(32.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF1F5F9)), // slate-100
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icono de Advertencia (Orange Circle)
                  Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFEDD5), // orange-100
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.warning_amber_rounded,
                      color: Color(0xFFEA580C), // orange-600
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  const Text(
                    "Acceso Restringido",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A), // slate-900
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  const Text(
                    "No estás registrado para usar esta aplicación. Por favor, contacta con el administrador para solicitar acceso.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF475569), // slate-600
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Caja de sugerencias (Slate box)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC), // slate-50
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Si crees que esto es un error:",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildBulletPoint("Verifica que la cuenta es correcta"),
                        _buildBulletPoint("Contacta con el administrador"),
                        _buildBulletPoint("Cierra sesión e inténtalo de nuevo"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Botón de reintento/log out opcional
                  TextButton(
                    onPressed: () {
                      // Lógica de logout aquí
                    },
                    child: const Text("Cerrar Sesión"),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(" • ", style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: Color(0xFF475569)),
            ),
          ),
        ],
      ),
    );
  }
}