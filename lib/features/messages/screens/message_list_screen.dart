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
  final _searchController = TextEditingController();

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
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Text('Pesan', style: AppTextStyles.displayLarge.copyWith(fontSize: 22)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: KerjainInput(
                label: '',
                hint: 'Cari percakapan...',
                controller: _searchController,
                suffixIcon: const Icon(LucideIcons.search, color: AppColors.textGray, size: 20),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _dummyMessages.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(LucideIcons.messageSquareOff, color: AppColors.textGray, size: 48),
                          const SizedBox(height: 16),
                          Text('Belum ada pesan', style: AppTextStyles.headingLarge.copyWith(fontSize: 16)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _dummyMessages.length,
                      itemBuilder: (context, index) {
                        final msg = _dummyMessages[index];
                        return GestureDetector(
                          onTap: () => context.go('/bookings/${msg['booking_id']}'),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: const BoxDecoration(
                              color: AppColors.dark,
                              border: Border(bottom: BorderSide(color: AppColors.lightGray, width: 1)),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor: AppColors.red,
                                  child: Text(msg['initials'], style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(msg['name'], style: AppTextStyles.bodyLarge.copyWith(fontSize: 14, fontWeight: FontWeight.w600)),
                                      const SizedBox(height: 4),
                                      Text(
                                        msg['last_message'],
                                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(msg['time'], style: AppTextStyles.bodySmall.copyWith(color: AppColors.textGray, fontSize: 11)),
                                    const SizedBox(height: 6),
                                    if (msg['unread'])
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: const BoxDecoration(color: AppColors.red, shape: BoxShape.circle),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
