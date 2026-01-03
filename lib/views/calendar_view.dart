import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
// Importamos tus nuevos componentes
import '../widgets/calendar/calendar_grid.dart';
import '../widgets/calendar/event_form.dart';
import '../widgets/calendar/event_list.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  
  // Esta lista simula tu base de datos de eventos
  // En el futuro, aquí conectaremos con Firebase
  final List<Map<String, dynamic>> _allEvents = [
    {
      'title': 'Cena Familiar Camachos',
      'startDate': DateTime.now().toIso8601String(),
      'color': '#FFB4A2',
      'location': 'Casa Abuela'
    },
    {
      'title': 'Reunión Trabajo',
      'startDate': DateTime.now().add(const Duration(hours: 2)).toIso8601String(),
      'color': '#A2D2FF',
      'location': 'Oficina'
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  // Lógica para abrir el formulario (EventForm)
  void _showAddEventSheet() {
    showModalBottomSheet(
      context: context,
      // CORRECCIÓN: El parámetro correcto es isScrollControlled
      isScrollControlled: true, 
      backgroundColor: Colors.transparent,
      builder: (context) => EventForm(
        onSave: (newEventData) {
          setState(() {
            _allEvents.add({
              'title': newEventData['title'],
              'startDate': _selectedDay!.toIso8601String(),
              'color': '#E0BBE4',
              'location': 'Tribu App'
            });
          });
          Navigator.pop(context);
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Evento guardado correctamente")),
          );
        },
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    // Filtramos los eventos para mostrar solo los del día seleccionado
    final eventsForSelectedDay = _allEvents.where((event) {
      final eventDate = DateTime.parse(event['startDate']);
      return isSameDay(eventDate, _selectedDay);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. EL GRID (Componente: CalendarGrid)
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: CalendarGrid(
                focusedDay: _focusedDay,
                selectedDay: _selectedDay,
                events: _allEvents, // Le pasamos todos los eventos para los marcadores
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
              ),
            ),
            
            const SizedBox(height: 30),
            
            // 2. CABECERA DE LA LISTA
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Agenda del día",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A)),
                  ),
                  Text(
                    "${eventsForSelectedDay.length} eventos",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // 3. LA LISTA DE EVENTOS (Componente: EventList)
            EventList(
              events: eventsForSelectedDay,
            ),
            
            // Espacio extra al final para que el botón no tape el último evento
            const SizedBox(height: 80),
          ],
        ),
      ),
      
      // Botón flotante para añadir eventos
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddEventSheet,
        backgroundColor: const Color(0xFFFFB4A2),
        elevation: 4,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Nuevo Evento", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}