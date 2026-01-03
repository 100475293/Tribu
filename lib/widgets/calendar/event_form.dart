import 'package:flutter/material.dart';

class EventForm extends StatefulWidget {
  final Function(Map<String, dynamic>) onSave;

  const EventForm({super.key, required this.onSave});

  @override
  State<EventForm> createState() => _EventFormState();
}

class _EventFormState extends State<EventForm> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  Color _selectedColor = const Color(0xFFFFB4A2);
  bool _isAllDay = false;

  final List<Color> _colors = [
    const Color(0xFFFFB4A2), const Color(0xFFA8E6CF),
    const Color(0xFFE0BBE4), const Color(0xFFA2D2FF),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20, right: 20, top: 20,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Nuevo Evento", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: "Título",
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text("Todo el día"),
              value: _isAllDay,
              onChanged: (val) => setState(() => _isAllDay = val),
            ),
            const SizedBox(height: 12),
            const Text("Color"),
            Row(
              children: _colors.map((color) => GestureDetector(
                onTap: () => setState(() => _selectedColor = color),
                child: Container(
                  margin: const EdgeInsets.all(8),
                  width: 30, height: 30,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _selectedColor == color ? Colors.black : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
              )).toList(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => widget.onSave({'title': _titleController.text, 'color': _selectedColor}),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB4A2),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Crear Evento", style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}