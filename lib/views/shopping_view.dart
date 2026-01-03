import 'package:flutter/material.dart';
import '../models/shopping_list_model.dart';

class ShoppingView extends StatefulWidget {
  const ShoppingView({super.key});

  @override
  State<ShoppingView> createState() => _ShoppingViewState();
}

class _ShoppingViewState extends State<ShoppingView> {
  final TextEditingController _listNameController = TextEditingController();
  final TextEditingController _itemNameController = TextEditingController();
  
  // Datos simulados (en el futuro vendrán de Firestore)
  List<ShoppingList> _allLists = [];
  ShoppingList? _selectedList;
  bool _isGenerating = false;

  void _handleCreateList() {
    if (_listNameController.text.isEmpty) return;
    setState(() {
      final newList = ShoppingList(
        id: DateTime.now().toString(),
        familyId: 'family123',
        name: _listNameController.text,
        items: [],
      );
      _allLists.insert(0, newList);
      _selectedList = newList;
      _listNameController.clear();
    });
  }

  void _handleAddItem() {
    if (_itemNameController.text.isEmpty || _selectedList == null) return;
    setState(() {
      final newItem = ShoppingItem(
        name: _itemNameController.text,
        quantity: '1',
      );
      _selectedList!.items.add(newItem);
      _itemNameController.clear();
    });
  }

  void _handleToggleItem(ShoppingItem item) {
    setState(() {
      item.completed = !item.completed;
    });
  }

  // Simulación de Generación por IA
  void _handleGenerateAI() async {
    setState(() => _isGenerating = true);
    
    // Aquí es donde iría la llamada a Gemini
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      final aiItems = [
        ShoppingItem(name: 'Leche', quantity: '2L'),
        ShoppingItem(name: 'Pan integral', quantity: '1'),
        ShoppingItem(name: 'Aguacates', quantity: '3'),
        ShoppingItem(name: 'Pechuga de pollo', quantity: '500g'),
      ];
      
      final aiList = ShoppingList(
        id: 'ai_${DateTime.now()}',
        familyId: 'family123',
        name: 'Lista Sugerida por IA ✨',
        items: aiItems,
      );
      
      _allLists.insert(0, aiList);
      _selectedList = aiList;
      _isGenerating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildListSelector(),
          const SizedBox(height: 24),
          if (_selectedList != null) _buildActiveList() else _buildEmptyState(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFFA2D2FF), Color(0xFF7CB9E8)]),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.shopping_cart, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                const Text("Listas de Compra", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
              ],
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: _isGenerating ? null : _handleGenerateAI,
          icon: _isGenerating 
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
            : const Icon(Icons.auto_awesome, size: 18),
          label: Text(_isGenerating ? "Generando..." : "IA Sugerir"),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC5A3FF),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        )
      ],
    );
  }

  Widget _buildListSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _listNameController,
          decoration: InputDecoration(
            hintText: "Nueva lista (ej. Cena Viernes)...",
            suffixIcon: IconButton(icon: const Icon(Icons.add_circle, color: Color(0xFFA2D2FF)), onPressed: _handleCreateList),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _allLists.length,
            itemBuilder: (context, index) {
              final list = _allLists[index];
              bool isSelected = _selectedList?.id == list.id;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(list.name),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedList = list),
                  selectedColor: const Color(0xFFA2D2FF).withOpacity(0.3),
                  labelStyle: TextStyle(color: isSelected ? const Color(0xFF0056A4) : Colors.grey[600], fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
                ),
              );
            },
          ),
        )
      ],
    );
  }

  Widget _buildActiveList() {
    return Column(
      children: [
        TextField(
          controller: _itemNameController,
          decoration: InputDecoration(
            hintText: "Añadir artículo...",
            suffixIcon: IconButton(icon: const Icon(Icons.add), onPressed: _handleAddItem),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
          onSubmitted: (_) => _handleAddItem(),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFA2D2FF).withOpacity(0.2))),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _selectedList!.items.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = _selectedList!.items[index];
              return ListTile(
                leading: Checkbox(
                  value: item.completed,
                  activeColor: const Color(0xFFA2D2FF),
                  onChanged: (_) => _handleToggleItem(item),
                ),
                title: Text(item.name, style: TextStyle(decoration: item.completed ? TextDecoration.lineThrough : null, color: item.completed ? Colors.grey : const Color(0xFF4A4A4A))),
                trailing: Text(item.quantity ?? '', style: const TextStyle(color: Colors.grey)),
              );
            },
          ),
        )
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Icon(Icons.shopping_bag_outlined, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text("Selecciona o crea una lista para empezar", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}