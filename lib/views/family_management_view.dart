import 'package:flutter/material.dart';
// Importación de tus 6 componentes
import '../widgets/family_management/activity_section.dart';
import '../widgets/family_management/members_section.dart';
import '../widgets/family_management/family_profile.dart';
import '../widgets/family_management/invite_section.dart';

class FamilyManagementView extends StatefulWidget {
  const FamilyManagementView({super.key});

  @override
  State<FamilyManagementView> createState() => _FamilyManagementViewState();
}

class _FamilyManagementViewState extends State<FamilyManagementView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Datos simulados (En el futuro vendrán de tu AuthProvider y Firestore)
  final String _currentUserEmail = "mario@email.com";
  final bool _isAdmin = true; // Simula que el usuario actual es admin
  
  final Map<String, dynamic> _familyData = {
    'id': 'fam_123',
    'name': 'Familia Camachos',
    'description': 'Nuestra tribu unida. Valores: Respeto y apoyo mutuo.',
    'invite_code': 'TRIBU2024',
  };

  final List<Map<String, dynamic>> _members = [
    {'user_name': 'Mario', 'user_email': 'mario@email.com', 'role': 'admin', 'color': '#FFB4A2', 'avatar_emoji': '👨‍💻'},
    {'user_name': 'Elena', 'user_email': 'elena@email.com', 'role': 'parent', 'color': '#A8E6CF', 'avatar_emoji': '👩‍🎨'},
    {'user_name': 'Carlos', 'user_email': 'carlos@email.com', 'role': 'child', 'color': '#A2D2FF', 'avatar_emoji': '👦'},
  ];

  @override
  void initState() {
    super.initState();
    // Definimos 4 pestañas: Actividad, Miembros, Perfil e Invitaciones
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // Barra de navegación de pestañas (Tabs)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFFFE0D0)),
            ),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: const Color(0xFFFFB4A2).withOpacity(0.2),
              ),
              labelColor: const Color(0xFF4A4A4A),
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              tabs: const [
                Tab(text: "Actividad", icon: Icon(Icons.analytics_outlined, size: 20)),
                Tab(text: "Miembros", icon: Icon(Icons.groups_outlined, size: 20)),
                Tab(text: "Perfil", icon: Icon(Icons.home_work_outlined, size: 20)),
                Tab(text: "Invitar", icon: Icon(Icons.person_add_alt_outlined, size: 20)),
              ],
            ),
          ),
          
          // Contenido de las pestañas
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // 1. ActivitySection
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: ActivitySection(
                    familyMembers: _members,
                    familyId: _familyData['id'],
                  ),
                ),
                
                // 2. MembersSection (Contiene MemberCard y EditMemberDialog)
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: MembersSection(
                    familyMembers: _members,
                    currentUserEmail: _currentUserEmail,
                    isAdmin: _isAdmin,
                  ),
                ),
                
                // 3. FamilyProfile
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: FamilyProfile(
                    family: _familyData,
                    isAdmin: _isAdmin,
                  ),
                ),
                
                // 4. InviteSection
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: InviteSection(
                    family: _familyData,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}