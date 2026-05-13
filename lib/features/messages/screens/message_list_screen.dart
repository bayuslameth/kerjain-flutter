import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/kerjain_input.dart';

class MessageListScreen extends StatefulWidget {
  const MessageListScreen({super.key});

  @override
  State<MessageListScreen> createState() => _MessageListScreenState();
}

class _MessageListScreenState extends State<MessageListScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _dummyMessages = [
    {
      'booking_id': '1',
      'name': 'Budi Santoso',
      'initials': 'B',
      'last_message': 'Halo, desainnya sudah bisa dimulai ya.',
      'time': '12:40',
      'unread': true,
    },
    {
      'booking_id': '2',
      'name': 'Dewi Lestari',
      'initials': 'D',
      'last_message': 'Terima kasih atas kerjasamanya kak.',
      'time': 'Kemarin',
      'unread': false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Text(
                'Pesan',
                style: AppTextStyles.displayLarge.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Search Input
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: KerjainInput(
                label: '',
                hint: 'Cari percakapan...',
                controller: _searchController,
                suffixIcon: const Icon(
                  LucideIcons.search,
                  color: AppColors.textGray,
                  size: 20,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Message List or Empty State
            Expanded(
              child: _dummyMessages.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: _dummyMessages.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: AppColors.lightGray,
                        height: 1,
                        thickness: 1,
                        indent:
                            84, // Align with text content (Avatar width + paddings)
                      ),
                      itemBuilder: (context, index) {
                        return _buildMessageTile(_dummyMessages[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.15),
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.lightGray, width: 1),
                ),
                child: const Icon(
                  LucideIcons.messageSquareOff,
                  color: AppColors.textGray,
                  size: 48,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Belum ada pesan',
                style: AppTextStyles.headingLarge.copyWith(
                  fontSize: 18,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Percakapan dengan klien atau freelancer\nakan muncul di sini.',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontSize: 14,
                  color: AppColors.textGray,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMessageTile(Map<String, dynamic> msg) {
    final bool isUnread = msg['unread'] ?? false;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => context.go('/bookings/${msg['booking_id']}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              // Avatar
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isUnread
                        ? AppColors.red.withOpacity(0.5)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: isUnread ? AppColors.red : AppColors.midGray,
                  child: Text(
                    msg['initials'],
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isUnread ? AppColors.white : AppColors.textGray,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Message Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      msg['name'],
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontSize: 15,
                        fontWeight: isUnread
                            ? FontWeight.w700
                            : FontWeight.w600,
                        color: AppColors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      msg['last_message'],
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: isUnread ? AppColors.white : AppColors.textGray,
                        fontSize: 13,
                        fontWeight: isUnread
                            ? FontWeight.w500
                            : FontWeight.w400,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // Time and Indicator
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    msg['time'],
                    style: AppTextStyles.bodySmall.copyWith(
                      color: isUnread ? AppColors.red : AppColors.textGray,
                      fontSize: 12,
                      fontWeight: isUnread ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (isUnread)
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.red,
                        shape: BoxShape.circle,
                      ),
                    )
                  else
                    const SizedBox(
                      height: 10,
                    ), // Placeholder to maintain vertical alignment
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
