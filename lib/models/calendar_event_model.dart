import 'package:cloud_firestore/cloud_firestore.dart';

class CalendarEvent {
  final String id;
  final String familyId;
  final String title;
  final String? description;
  final DateTime startDate;
  final DateTime? endDate;
  final bool allDay;
  final String? color;
  final String? location;
  final int? reminderMinutes;
  final String source;

  CalendarEvent({
    required this.id,
    required this.familyId,
    required this.title,
    this.description,
    required this.startDate,
    this.endDate,
    this.allDay = false,
    this.color,
    this.location,
    this.reminderMinutes,
    this.source = 'tribu',
  });

  factory CalendarEvent.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return CalendarEvent(
      id: doc.id,
      familyId: data['family_id'] ?? '',
      title: data['title'] ?? '',
      description: data['description'],
      // Convertimos el Timestamp de Firebase a DateTime de Dart
      startDate: (data['start_date'] as Timestamp).toDate(),
      endDate: data['end_date'] != null ? (data['end_date'] as Timestamp).toDate() : null,
      allDay: data['all_day'] ?? false,
      color: data['color'],
      location: data['location'],
      reminderMinutes: data['reminder_minutes']?.toInt(),
      source: data['source'] ?? 'tribu',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'family_id': familyId,
      'title': title,
      'description': description,
      'start_date': Timestamp.fromDate(startDate),
      'end_date': endDate != null ? Timestamp.fromDate(endDate!) : null,
      'all_day': allDay,
      'color': color,
      'location': location,
      'reminder_minutes': reminderMinutes,
      'source': source,
    };
  }
}