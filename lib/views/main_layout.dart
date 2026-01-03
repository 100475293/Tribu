import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Título traducido desde el JSON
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
            
            // Opción: Inicio
            ListTile(
              leading: const Icon(Icons.home),
              title: Text("nav_home").tr(),
              selected: _selectedIndex == 0,
              onTap: () => setState(() => _selectedIndex = 0),
            ),

            // Opción: Calendario
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text("nav_calendar").tr(),
              selected: _selectedIndex == 1,
              onTap: () => setState(() => _selectedIndex = 1),
            ),

            // Opción: Gastos
            ListTile(
              leading: const Icon(Icons.account_balance_wallet),
              title: Text("nav_expenses").tr(),
              selected: _selectedIndex == 2,
              onTap: () => setState(() => _selectedIndex = 2),
            ),

            // Opción: Asistente de IA
            ListTile(
              leading: const Icon(Icons.auto_awesome),
              title: Text("sidebar_ai_assistant").tr(),
              subtitle: Text("sidebar_ai_assistant_subtitle").tr(),
              onTap: () {
                // Lógica IA
              },
            ),

            const Divider(),

            // Opción: Mi Perfil
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text("sidebar_my_profile").tr(),
              onTap: () {},
            ),

            // Opción: Cerrar Sesión (CORREGIDA)
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: Text(
                "sidebar_logout".tr(), // El método .tr() se aplica al String
                style: const TextStyle(color: Colors.red), // El estilo se aplica al Text
              ),
              onTap: () {
                // Lógica logout
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Traducción con argumentos (el nombre Mario sustituye {} en el JSON si se configura así)
            Text("dashboard_welcome").tr(args: ['Mario']), 
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Interruptor de idioma para probar
                if (context.locale == const Locale('es')) {
                  context.setLocale(const Locale('en'));
                } else {
                  context.setLocale(const Locale('es'));
                }
              },
              child: const Text("Cambiar Idioma / Change Language"),
            ),
          ],
        ),
      ),
    );
  }
}