import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

// 1. IMPORTANTE: Importamos las vistas que queremos mostrar
import 'dashboard_view.dart'; // Asegúrate de que este archivo existe
import 'calendar_view.dart';  // Asegúrate de que este archivo existe
import 'expenses_view.dart';  // Ya sabemos que este existe

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // 2. Definimos la lista de pantallas que corresponden a cada opción del menú
  final List<Widget> _screens = [
    const DashboardView(),      // Índice 0: Inicio
    const CalendarView(),       // Índice 1: Calendario
    const ExpensesView(),       // Índice 2: Gastos
  ];

  // Función para cambiar de pestaña y cerrar el menú lateral
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context); // Cierra el cajón (Drawer) automáticamente al pulsar
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("header_title").tr(), 
        backgroundColor: const Color(0xFFFFB4A2),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFFFB4A2)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Color(0xFFFFB4A2)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "sidebar_your_family_hub".tr(),
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            
            // Opción: Inicio (Índice 0)
            ListTile(
              leading: const Icon(Icons.home),
              title: Text("nav_home").tr(),
              selected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0), // Usamos nuestra nueva función
            ),

            // Opción: Calendario (Índice 1)
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text("nav_calendar").tr(),
              selected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1),
            ),

            // Opción: Gastos (Índice 2)
            ListTile(
              leading: const Icon(Icons.account_balance_wallet),
              title: Text("nav_expenses").tr(),
              selected: _selectedIndex == 2,
              onTap: () => _onItemTapped(2),
            ),

            // Opción: Asistente de IA (Sin índice asociado por ahora)
            ListTile(
              leading: const Icon(Icons.auto_awesome),
              title: Text("sidebar_ai_assistant").tr(),
              subtitle: Text("sidebar_ai_assistant_subtitle").tr(),
              onTap: () {
                // Aquí pondremos la navegación a la IA en el futuro
                Navigator.pop(context); 
              },
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text("sidebar_my_profile").tr(),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: Text(
                "sidebar_logout".tr(),
                style: const TextStyle(color: Colors.red),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
      // 3. AQUÍ ESTÁ LA MAGIA: El cuerpo cambia según el índice seleccionado
      body: _screens[_selectedIndex], 
    );
  }
}