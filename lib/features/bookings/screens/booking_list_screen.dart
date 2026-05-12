import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/kerjain_badge.dart';

class BookingListScreen extends StatefulWidget {
  const BookingListScreen({super.key});

  @override
  State<BookingListScreen> createState() => _BookingListScreenState();
}

class _BookingListScreenState extends State<BookingListScreen> {
  final List<String> _tabs = ["Semua", "Pending", "Diterima", "Selesai", "Ditolak"];
  String _selectedTab = "Semua";

  final List<Map<String, dynamic>> _dummyBookings = [
    {'id': '1', 'title': 'Logo Design Profesional', 'status': 'pending', 'name': 'Budi Santoso', 'date': '12 Mei 2026'},
    {'id': '2', 'title': 'Web Development Company', 'status': 'accepted', 'name': 'Dewi Lestari', 'date': '10 Mei 2026'},
    {'id': '3', 'title': 'Video Editing', 'status': 'done', 'name': 'Reza Rahardian', 'date': '08 Mei 2026'},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedTab == 'Semua' 
      ? _dummyBookings 
      : _dummyBookings.where((b) => b['status'] == _selectedTab.toLowerCase()).toList();

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Text('Booking Saya', style: AppTextStyles.displayLarge.copyWith(fontSize: 22)),
            ),
            
            // Custom Tab Bar
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: _tabs.map((tab) {
                  final isActive = _selectedTab == tab;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedTab = tab),
                    child: Container(
                      margin: const EdgeInsets.only(right: 24),
                      padding: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isActive ? AppColors.red : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        tab,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isActive ? AppColors.white : AppColors.textGray,
                          fontSize: 13,
                          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // List
            Expanded(
              child: RefreshIndicator(
                color: AppColors.red,
                backgroundColor: AppColors.dark,
                onRefresh: () async {
                  await Future.delayed(const Duration(seconds: 1));
                },
                child: filtered.isEmpty 
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(LucideIcons.packageOpen, color: AppColors.textGray, size: 48),
                          const SizedBox(height: 16),
                          Text('Belum ada booking', style: AppTextStyles.headingLarge.copyWith(fontSize: 16)),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        return _buildBookingCard(filtered[index]);
                      },
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard(Map<String, dynamic> data) {
    Color statusColor;
    BadgeType badgeType;
    String badgeLabel;

    switch (data['status']) {
      case 'accepted':
        statusColor = AppColors.red;
        badgeType = BadgeType.accepted;
        badgeLabel = 'DITERIMA';
        break;
      case 'done':
        statusColor = AppColors.white;
        badgeType = BadgeType.done;
        badgeLabel = 'SELESAI';
        break;
      case 'rejected':
        statusColor = AppColors.lightGray;
        badgeType = BadgeType.rejected;
        badgeLabel = 'DITOLAK';
        break;
      default:
        statusColor = AppColors.textGray;
        badgeType = BadgeType.pending;
        badgeLabel = 'PENDING';
    }

    return GestureDetector(
      onTap: () => context.go('/bookings/${data['id']}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.dark,
          border: Border.all(color: AppColors.lightGray, width: 1),
        ),
        child: Row(
          children: [
            Container(width: 4, height: 120, color: statusColor),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            data['title'],
                            style: AppTextStyles.bodyLarge.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        KerjainBadge(label: badgeLabel, type: badgeType),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(LucideIcons.user, color: AppColors.textGray, size: 14),
                        const SizedBox(width: 6),
                        Text(data['name'], style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(LucideIcons.calendar, color: AppColors.textGray, size: 14),
                        const SizedBox(width: 6),
                        Text(data['date'], style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13)),
                      ],
                    ),
                    if (data['status'] == 'pending') ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppColors.red),
                                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                minimumSize: const Size(0, 36),
                              ),
                              child: Text('Tolak', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.red,
                                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                minimumSize: const Size(0, 36),
                              ),
                              child: Text('Terima', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white)),
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (data['status'] == 'done') ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 36,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.red),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                          ),
                          child: Text('Beri Ulasan', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.red)),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
