import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarGrid extends StatelessWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final Function(DateTime, DateTime) onDaySelected;
  final List<dynamic> events; // Aquí vendrán tus CalendarEvent

  const CalendarGrid({
    super.key,
    required this.focusedDay,
    this.selectedDay,
    required this.onDaySelected,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    return TableCalendar(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: focusedDay,
      selectedDayPredicate: (day) => isSameDay(selectedDay, day),
      onDaySelected: onDaySelected,
      startingDayOfWeek: StartingDayOfWeek.monday,
      calendarStyle: const CalendarStyle(
        outsideDaysVisible: false,
        todayDecoration: BoxDecoration(color: Color(0xFFA8E6CF), shape: BoxShape.circle),
        selectedDecoration: BoxDecoration(color: Color(0xFFFFB4A2), shape: BoxShape.circle),
      ),
      // Esta función permite pintar los puntitos o iconos debajo de cada día
      eventLoader: (day) {
        return events.where((e) => isSameDay(DateTime.parse(e.startDate), day)).toList();
      },
    );
  }
}