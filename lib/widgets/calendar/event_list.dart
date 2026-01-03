import 'package:flutter/material.dart';

class EventList extends StatelessWidget {
  final List<dynamic> events;

  const EventList({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const Center(child: Text("No hay eventos programados"));
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Color(int.parse(event.color.replaceFirst('#', '0xFF'))).withOpacity(0.2)),
          ),
          color: Color(int.parse(event.color.replaceFirst('#', '0xFF'))).withOpacity(0.05),
          child: ListTile(
            leading: CircleAvatar(
              radius: 6,
              backgroundColor: Color(int.parse(event.color.replaceFirst('#', '0xFF'))),
            ),
            title: Text(event.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(event.location ?? "Sin ubicación"),
            trailing: const Icon(Icons.more_vert),
          ),
        );
      },
    );
  }
}