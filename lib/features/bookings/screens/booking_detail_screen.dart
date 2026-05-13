import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/kerjain_input.dart';
import '../../../shared/widgets/kerjain_button.dart';

class BookingDetailScreen extends StatefulWidget {
  final String id;
  const BookingDetailScreen({super.key, required this.id});

  @override
  State<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends State<BookingDetailScreen> {
  final _messageController = TextEditingController();
  int _reviewStars = 0;

  void _showReviewSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.dark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.lightGray, width: 1),
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: EdgeInsets.only(
                top: 16,
                left: 24,
                right: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: 48,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: BoxDecoration(
                        color: AppColors.lightGray,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  Text(
                    'Beri Ulasan',
                    style: AppTextStyles.headingLarge.copyWith(fontSize: 20),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.midGray,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.lightGray, width: 1),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 20,
                          backgroundColor: AppColors.red,
                          child: Text(
                            'B',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Budi Santoso',
                                style: AppTextStyles.bodyLarge.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Freelancer',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textGray,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Rating',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      final isSelected = index < _reviewStars;
                      return GestureDetector(
                        onTap: () {
                          setSheetState(() => _reviewStars = index + 1);
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: AnimatedScale(
                            scale: isSelected ? 1.1 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            child: Icon(
                              isSelected ? LucideIcons.star : LucideIcons.star,
                              color: isSelected
                                  ? AppColors.red
                                  : AppColors.textGray,
                              size: 40,
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 28),

                  KerjainInput(
                    label: 'Komentar',
                    hint: 'Bagaimana pengalaman Anda?',
                    keyboardType: TextInputType.multiline,
                  ),
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    child: KerjainButton(
                      label: 'Kirim Ulasan',
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Ulasan terkirim'),
                            backgroundColor: AppColors.red,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: Text(
          'Detail Booking',
          style: AppTextStyles.bodyLarge.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.white),
          onPressed: () {
            // PERBAIKAN TOMBOL BACK
            if (context.canPop()) {
              context.pop();
            } else {
              // Fallback jika context.go() menghapus riwayat stack.
              // Ganti '/bookings' sesuai dengan nama route utama/sebelumnya milik Anda
              context.go('/bookings');
            }
          },
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.lightGray, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Timeline
            Text(
              'Status Booking',
              style: AppTextStyles.bodyLarge.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.lightGray, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTimelineStep(
                    'Dipesan',
                    'Menunggu konfirmasi freelancer',
                    '12:00',
                    true,
                    true,
                  ),
                  _buildTimelineStep(
                    'Diterima',
                    'Freelancer telah menyetujui pesanan',
                    '12:30',
                    true,
                    true,
                  ),
                  _buildTimelineStep(
                    'Selesai',
                    'Pekerjaan telah diselesaikan',
                    '-',
                    false,
                    false,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Info Card
            Text(
              'Informasi Pesanan',
              style: AppTextStyles.bodyLarge.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.lightGray, width: 1),
              ),
              child: Column(
                children: [
                  _buildInfoRow('ID Booking', '#BK-${widget.id}'),
                  const Divider(color: AppColors.lightGray, height: 24),
                  _buildInfoRow('Layanan', 'Logo Design Profesional'),
                  const Divider(color: AppColors.lightGray, height: 24),
                  _buildInfoRow('Tanggal', '12 Mei 2026'),
                  const Divider(color: AppColors.lightGray, height: 24),
                  _buildInfoRow('Catatan', '-'),
                  const Divider(color: AppColors.lightGray, height: 24),
                  _buildInfoRow('Total Harga', 'Rp 350.000', isTotal: true),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Action (example done state)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: KerjainButton(
                label: 'Beri Ulasan',
                onPressed: _showReviewSheet,
              ),
            ),
            const SizedBox(height: 32),

            // Chat Section
            Row(
              children: [
                Text(
                  'Diskusi',
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  LucideIcons.messageCircle,
                  color: AppColors.red,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 380,
              decoration: BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.lightGray, width: 1),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        _buildMessage(
                          true,
                          'Halo, desainnya sudah bisa dimulai ya.',
                          '12:40',
                        ),
                        _buildMessage(
                          false,
                          'Siap kak, akan saya kerjakan dan update besok pagi.',
                          '12:45',
                        ),
                        _buildMessage(
                          false,
                          'Apakah ada preferensi warna tertentu?',
                          '12:46',
                        ),
                        _buildMessage(
                          true,
                          'Warna biru dan putih ya.',
                          '12:50',
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.black,
                      border: Border(
                        top: BorderSide(color: AppColors.lightGray, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.white,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Ketik pesan...',
                              hintStyle: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textGray,
                              ),
                              filled: true,
                              fillColor: AppColors.midGray,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () {
                            if (_messageController.text.isNotEmpty) {
                              _messageController.clear();
                              FocusScope.of(context).unfocus();
                            }
                          },
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: const BoxDecoration(
                              color: AppColors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.send,
                              color: AppColors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineStep(
    String title,
    String subtitle,
    String time,
    bool isActive,
    bool isLineActive,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: isActive ? AppColors.red : AppColors.dark,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isActive ? AppColors.red : AppColors.textGray,
                  width: 2,
                ),
              ),
            ),
            if (title != 'Selesai')
              Container(
                width: 2,
                height: 40,
                margin: const EdgeInsets.symmetric(vertical: 4),
                color: isLineActive
                    ? AppColors.red.withOpacity(0.5)
                    : AppColors.lightGray,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isActive ? AppColors.white : AppColors.textGray,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textGray,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              if (title != 'Selesai') const SizedBox(height: 16),
            ],
          ),
        ),
        Text(
          time,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textGray,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isTotal = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textGray,
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isTotal ? AppColors.red : AppColors.white,
              fontSize: 14,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessage(bool isMine, String text, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: isMine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            margin: isMine
                ? const EdgeInsets.only(left: 48)
                : const EdgeInsets.only(right: 48),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isMine ? AppColors.red : AppColors.midGray,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: isMine
                    ? const Radius.circular(16)
                    : const Radius.circular(4),
                bottomRight: isMine
                    ? const Radius.circular(4)
                    : const Radius.circular(16),
              ),
              border: isMine
                  ? null
                  : Border.all(color: AppColors.lightGray, width: 1),
            ),
            child: Text(
              text,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.white,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: EdgeInsets.only(
              left: isMine ? 0 : 4,
              right: isMine ? 4 : 0,
            ),
            child: Text(
              time,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textGray,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
