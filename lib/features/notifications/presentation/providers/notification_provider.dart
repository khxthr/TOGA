import 'package:flutter_riverpod/flutter_riverpod.dart';

class TogaNotification {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  bool isRead;

  TogaNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
  });
}

class NotificationNotifier extends StateNotifier<List<TogaNotification>> {
  NotificationNotifier() : super([]) {
    _loadMockNotifications();
  }

  void _loadMockNotifications() {
    state = [
      TogaNotification(
        id: '1',
        title: 'Upcoming flight reminder',
        message: 'Navigation Exercise tomorrow 07:30 AM',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      TogaNotification(
        id: '2',
        title: 'Study reminder',
        message: 'Meteorology quiz due tomorrow',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      TogaNotification(
        id: '3',
        title: 'Instructor feedback',
        message: 'New feedback on Navigation lesson',
        timestamp: DateTime.now().subtract(const Duration(hours: 24)),
      ),
    ];
  }

  void markAsRead(String id) {
    state = [
      for (final n in state)
        if (n.id == id) TogaNotification(id: n.id, title: n.title, message: n.message, timestamp: n.timestamp, isRead: true)
        else n
    ];
  }

  int get unreadCount => state.where((n) => !n.isRead).length;
}

final notificationProvider = StateNotifierProvider<NotificationNotifier, List<TogaNotification>>((ref) {
  return NotificationNotifier();
});
