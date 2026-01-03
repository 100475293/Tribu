import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PrintableExpensesView extends StatelessWidget {
  const PrintableExpensesView({super.key});

  @override
  Widget build(BuildContext context) {
    // Datos simulados (vendrán de tus modelos en el futuro)
    final String familyName = "Familia Camachos";
    final String generatedDate = DateFormat('MMMM d, yyyy').format(DateTime.now());

    final List<Map<String, dynamic>> dummyExpenses = [
      {'date': '2023-12-20', 'desc': 'Mercadona', 'cat': 'Groceries', 'amount': 45.50},
      {'date': '2023-12-21', 'desc': 'Factura Luz', 'cat': 'Utilities', 'amount': 85.20},
      {'date': '2023-12-22', 'desc': 'Cena Pizza', 'cat': 'Dining', 'amount': 32.00},
    ];

    return Scaffold(
      backgroundColor: Colors.white, // Fondo blanco para simular papel
      appBar: AppBar(
        title: const Text("Vista de Impresión", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.print_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Preparando documento para imprimir...")),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cabecera del Reporte
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "REPORTE DE GASTOS", 
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.2)
                    ),
                    Text(
                      familyName, 
                      style: const TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w500)
                    ),
                  ],
                ),
                Text(generatedDate, style: const TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 40),
            
            const Text(
              "Todas las Transacciones", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)
            ),
            const SizedBox(height: 20),

            // Tabla de Gastos Corregida
            Table(
              border: TableBorder.all(color: Colors.grey.shade300, width: 1),
              columnWidths: const {
                0: FlexColumnWidth(2), // Fecha
                1: FlexColumnWidth(4), // Descripción
                2: FlexColumnWidth(2), // Cantidad
              },
              children: [
                // Fila de Encabezado con la corrección de BoxDecoration
                TableRow(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                  ),
                  children: const [
                    _TableCell(text: "Fecha", isHeader: true),
                    _TableCell(text: "Descripción", isHeader: true),
                    _TableCell(text: "Cantidad", isHeader: true),
                  ],
                ),
                // Mapeo de filas de datos
                ...dummyExpenses.map((e) => TableRow(
                  children: [
                    _TableCell(text: e['date']),
                    _TableCell(text: e['desc']),
                    _TableCell(text: "${e['amount'].toStringAsFixed(2)} €"),
                  ],
                )),
              ],
            ),
            
            const SizedBox(height: 60),
            Center(
              child: Column(
                children: [
                  Text(
                    "Tribu App - Gestión Familiar Inteligente", 
                    style: TextStyle(color: Colors.grey.shade400, fontSize: 12, fontStyle: FontStyle.italic)
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Documento generado digitalmente",
                    style: TextStyle(color: Colors.grey, fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para las celdas para evitar repetición de código
class _TableCell extends StatelessWidget {
  final String text;
  final bool isHeader;

  const _TableCell({required this.text, this.isHeader = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Text(
        text,
        textAlign: isHeader ? TextAlign.center : TextAlign.left,
        style: TextStyle(
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
          fontSize: isHeader ? 14 : 13,
          color: const Color(0xFF4A4A4A),
        ),
      ),
    );
  }
}