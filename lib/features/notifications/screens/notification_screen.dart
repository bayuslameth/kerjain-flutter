import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/services/notification_service.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Map<String, dynamic>> _notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    final notifs = await NotificationService.getLocalNotifications();
    setState(() {
      _notifications = notifs;
    });
  }

  Future<void> _markAllAsRead() async {
    await NotificationService.markAllAsRead();
    _loadNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.white),
          onPressed: () => context.pop(),
        ),
        title: Text('Notifikasi', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
        actions: [
          TextButton(
            onPressed: _markAllAsRead,
            child: Text('Tandai semua dibaca', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red)),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.lightGray, height: 1),
        ),
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(LucideIcons.bellOff, color: AppColors.textGray, size: 48),
                  const SizedBox(height: 16),
                  Text('Belum ada notifikasi', style: AppTextStyles.headingLarge.copyWith(fontSize: 16)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notif = _notifications[index];
                final isRead = notif['isRead'] == true;
                
                IconData typeIcon;
                switch (notif['type']) {
                  case 'booking_update':
                  case 'booking_request':
                    typeIcon = LucideIcons.calendarCheck;
                    break;
                  case 'new_message':
                    typeIcon = LucideIcons.messageSquare;
                    break;
                  default:
                    typeIcon = LucideIcons.bell;
                }

                return GestureDetector(
                  onTap: () {
                    if (notif['data'] != null) {
                      NotificationService.handleNotificationTap(notif['data']);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: AppColors.lightGray, width: 1)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 6),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isRead ? Colors.transparent : AppColors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notif['title'] ?? '',
                                style: AppTextStyles.bodyLarge.copyWith(
                                  color: isRead ? AppColors.textGray : AppColors.white,
                                  fontSize: 14,
                                  fontWeight: isRead ? FontWeight.w400 : FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                notif['body'] ?? '',
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Beberapa saat yang lalu', // simplified time
                                style: AppTextStyles.bodySmall.copyWith(color: AppColors.textGray, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(typeIcon, color: AppColors.textGray, size: 18),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
