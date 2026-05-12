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
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Container(
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.lightGray, width: 1)),
              ),
              padding: EdgeInsets.only(
                top: 24,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Beri Ulasan', style: AppTextStyles.headingLarge.copyWith(fontSize: 18)),
                  const SizedBox(height: 16),
                  
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.midGray,
                      border: Border.all(color: AppColors.lightGray, width: 1),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(radius: 16, backgroundColor: AppColors.red, child: Text('B', style: TextStyle(color: Colors.white, fontSize: 12))),
                        const SizedBox(width: 12),
                        Text('Budi Santoso', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  Text('Rating', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white)),
                  const SizedBox(height: 8),
                  Row(
                    children: List.generate(5, (index) {
                      final isSelected = index < _reviewStars;
                      return GestureDetector(
                        onTap: () {
                          setSheetState(() => _reviewStars = index + 1);
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Icon(
                            isSelected ? LucideIcons.star : LucideIcons.star,
                            color: isSelected ? AppColors.red : AppColors.textGray,
                            size: 32,
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),

                  KerjainInput(
                    label: 'Komentar',
                    hint: 'Bagaimana pengalaman Anda?',
                    keyboardType: TextInputType.multiline,
                  ),
                  const SizedBox(height: 24),

                  KerjainButton(
                    label: 'Kirim Ulasan',
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ulasan terkirim')));
                    },
                  ),
                ],
              ),
            );
          }
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: Text('Detail Booking', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.black,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.white),
          onPressed: () => context.pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.lightGray, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Timeline
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.dark,
                border: Border.all(color: AppColors.lightGray, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Status Booking', style: AppTextStyles.bodyLarge.copyWith(fontSize: 14, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 16),
                  _buildTimelineStep('Dipesan', 'Menunggu konfirmasi', '12:00', true, true),
                  _buildTimelineStep('Diterima', 'Freelancer setuju', '12:30', true, true),
                  _buildTimelineStep('Selesai', 'Pekerjaan selesai', '-', false, false),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.dark,
                border: Border.all(color: AppColors.lightGray, width: 1),
              ),
              child: Column(
                children: [
                  _buildInfoRow('ID Booking', '#BK-${widget.id}'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Layanan', 'Logo Design Profesional'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Tanggal', '12 Mei 2026'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Catatan', '-'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Harga', 'Rp 350.000'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Action (example done state)
            SizedBox(
              width: double.infinity,
              height: 48,
              child: KerjainButton(
                label: 'Beri Ulasan',
                onPressed: _showReviewSheet,
              ),
            ),
            const SizedBox(height: 24),

            // Chat Section
            Row(
              children: [
                Text('Pesan', style: AppTextStyles.bodyLarge.copyWith(fontSize: 14, fontWeight: FontWeight.w600)),
                const SizedBox(width: 8),
                const Icon(LucideIcons.messageSquare, color: AppColors.red, size: 16),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              height: 320,
              decoration: BoxDecoration(
                color: AppColors.dark,
                border: Border.all(color: AppColors.lightGray, width: 1),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        _buildMessage(true, 'Halo, desainnya sudah bisa dimulai ya.', '12:40'),
                        _buildMessage(false, 'Siap kak, akan saya update besok.', '12:45'),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: AppColors.black,
                      border: Border(top: BorderSide(color: AppColors.lightGray, width: 1)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            style: const TextStyle(color: AppColors.white),
                            decoration: InputDecoration(
                              hintText: 'Tulis pesan...',
                              hintStyle: const TextStyle(color: AppColors.textGray),
                              filled: true,
                              fillColor: AppColors.midGray,
                              border: const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide.none),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            if (_messageController.text.isNotEmpty) {
                              _messageController.clear();
                              // Send logic
                            }
                          },
                          child: Container(
                            width: 48,
                            height: 48,
                            color: AppColors.red,
                            child: const Icon(LucideIcons.send, color: AppColors.white, size: 18),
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

  Widget _buildTimelineStep(String title, String subtitle, String time, bool isActive, bool isLineActive) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: isActive ? AppColors.red : AppColors.lightGray,
                shape: BoxShape.circle,
                border: isActive ? null : Border.all(color: AppColors.textGray),
              ),
            ),
            if (title != 'Selesai')
              Container(
                width: 1,
                height: 32,
                color: isLineActive ? AppColors.red : AppColors.lightGray,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.bodyMedium.copyWith(color: isActive ? AppColors.white : AppColors.textGray, fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTextStyles.bodySmall.copyWith(fontSize: 12)),
              if (title != 'Selesai') const SizedBox(height: 16),
            ],
          ),
        ),
        Text(time, style: AppTextStyles.bodySmall.copyWith(fontSize: 12)),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 120, child: Text(label, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13))),
        Expanded(child: Text(value, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white, fontSize: 13))),
      ],
    );
  }

  Widget _buildMessage(bool isMine, String text, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            margin: isMine ? const EdgeInsets.only(left: 60) : const EdgeInsets.only(right: 60),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isMine ? AppColors.red : AppColors.midGray,
              border: isMine ? null : Border.all(color: AppColors.lightGray, width: 1),
            ),
            child: Text(text, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white, fontSize: 13)),
          ),
          const SizedBox(height: 4),
          Text(time, style: AppTextStyles.bodySmall.copyWith(fontSize: 10)),
        ],
      ),
    );
  }
}
