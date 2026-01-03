import 'package:flutter/material.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

enum NotificationCategory { calendar, expense, chat, family, profile, general }

class NotificationService extends ChangeNotifier {
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  NotificationService() {
    _initLocalNotifications();
  }

  // Inicialización del sistema de notificaciones
  Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(android: androidSettings, iOS: iosSettings);
    
    await _localNotifications.initialize(initSettings);
  }

  // Pedir permisos (Sustituye a Notification.requestPermission)
  Future<bool> requestPermission() async {
    final status = await Permission.notification.request();
    return status.isGranted;
  }

  // Lógica de filtrado (canNotify)
  bool canNotify(NotificationCategory category, Map<String, dynamic>? userPrefs) {
    if (userPrefs == null) return true;
    if (userPrefs['notifications_enabled'] == false) return false;

    switch (category) {
      case NotificationCategory.calendar:
        return userPrefs['calendar_alerts'] != false;
      case NotificationCategory.expense:
        return userPrefs['expense_alerts'] != false;
      case NotificationCategory.chat:
        return userPrefs['chat_alerts'] != false;
      case NotificationCategory.family:
        return userPrefs['family_alerts'] != false;
      default:
        return true;
    }
  }

  // Método principal: notify
  void notify(String title, String body, {
    NotificationCategory category = NotificationCategory.general,
    VoidCallback? onClick,
    Map<String, dynamic>? userPrefs,
  }) {
    if (!canNotify(category, userPrefs)) return;

    // 1. Mostrar TOAST (In-app notification - Estilo Sonner)
    showSimpleNotification(
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(body),
      leading: _getCategoryIcon(category),
      background: const Color(0xFFFFB4A2),
      duration: const Duration(seconds: 4),
      trailing: onClick != null 
        ? TextButton(onPressed: onClick, child: const Text("VER", style: TextStyle(color: Colors.white))) 
        : null,
    );

    // 2. Mostrar NOTIFICACIÓN DE SISTEMA (Si la app está en segundo plano o queremos persistencia)
    _showSystemNotification(title, body);
  }

  Icon _getCategoryIcon(NotificationCategory category) {
    switch (category) {
      case NotificationCategory.calendar: return const Icon(Icons.calendar_month, color: Colors.white);
      case NotificationCategory.expense: return const Icon(Icons.account_balance_wallet, color: Colors.white);
      case NotificationCategory.chat: return const Icon(Icons.chat_bubble, color: Colors.white);
      case NotificationCategory.family: return const Icon(Icons.groups, color: Colors.white);
      default: return const Icon(Icons.notifications, color: Colors.white);
    }
  }

  Future<void> _showSystemNotification(String title, String body) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails('tribu_channel', 'Tribu Notifications', importance: Importance.max),
      iOS: DarwinNotificationDetails(),
    );
    await _localNotifications.show(0, title, body, details);
  }
}