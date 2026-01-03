import 'package:flutter/material.dart';

class ExpenseForm extends StatefulWidget {
  final List<dynamic> familyMembers;
  final Function(Map<String, dynamic>) onSave;

  const ExpenseForm({super.key, required this.familyMembers, required this.onSave});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _descController = TextEditingController();
  final _amountController = TextEditingController();
  String? _paidByEmail;
  List<String> _participants = [];

  @override
  void initState() {
    super.initState();
    _participants = widget.familyMembers.map((m) => m['email'] as String).toList();
    _paidByEmail = _participants.isNotEmpty ? _participants.first : null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 24, right: 24, top: 24),
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Nuevo Gasto", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              controller: _descController,
              decoration: InputDecoration(labelText: "Descripción", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Importe (€)", filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
            ),
            const SizedBox(height: 20),
            const Text("Pagado por:", style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButton<String>(
              value: _paidByEmail,
              isExpanded: true,
              items: widget.familyMembers.map((m) => DropdownMenuItem(value: m['email'] as String, child: Text(m['name']))).toList(),
              onChanged: (val) => setState(() => _paidByEmail = val),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF87CEEB), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                onPressed: () {
                  widget.onSave({
                    'description': _descController.text,
                    'amount': double.tryParse(_amountController.text) ?? 0.0,
                    'paid_by_email': _paidByEmail,
                    'participants': _participants,
                  });
                },
                child: const Text("Guardar Gasto", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}