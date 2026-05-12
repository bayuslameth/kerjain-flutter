import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  
  static late GoRouter _router;

  static Future<void> initialize(GoRouter router) async {
    _router = router;
    await Firebase.initializeApp();
    
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();

    // Get FCM token and send to backend
    String? token = await messaging.getToken();
    if (token != null) {
      try {
        // await ApiClient().post('/fcm-token', {'token': token});
      } catch (e) {
        // Handle error
      }
    }

    // Local notifications setup
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings();
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _localNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null) {
          final data = jsonDecode(response.payload!);
          handleNotificationTap(data);
        }
      },
    );

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showLocalNotification(message);
      _saveNotificationLocally(message);
    });

    // Background tap handler
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      handleNotificationTap(message.data);
    });
  }

  static Future<void> showLocalNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'kerjain_channel',
      'KerjaIn Notifikasi',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );
    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
    );

    await _localNotificationsPlugin.show(
      message.hashCode,
      message.notification?.title,
      message.notification?.body,
      platformDetails,
      payload: jsonEncode(message.data),
    );
  }

  static void handleNotificationTap(Map<String, dynamic> data) {
    switch (data['type']) {
      case 'booking_update':
      case 'new_message':
        _router.go('/bookings/${data['booking_id']}');
        break;
      case 'booking_request':
        _router.go('/bookings');
        break;
      default:
        _router.go('/home');
    }
  }

  static Future<void> _saveNotificationLocally(RemoteMessage message) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('notifications') ?? [];
    
    final notif = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'type': message.data['type'] ?? 'info',
      'title': message.notification?.title ?? '',
      'body': message.notification?.body ?? '',
      'time': DateTime.now().toIso8601String(),
      'isRead': false,
      'data': message.data,
    };
    
    list.insert(0, jsonEncode(notif));
    await prefs.setStringList('notifications', list);
  }

  static Future<List<Map<String, dynamic>>> getLocalNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('notifications') ?? [];
    return list.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
  }

  static Future<void> markAllAsRead() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('notifications') ?? [];
    final updatedList = list.map((e) {
      final notif = jsonDecode(e) as Map<String, dynamic>;
      notif['isRead'] = true;
      return jsonEncode(notif);
    }).toList();
    await prefs.setStringList('notifications', updatedList);
  }
}
