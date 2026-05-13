import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/kerjain_badge.dart';
import '../../../shared/widgets/kerjain_button.dart';
import '../../../shared/widgets/kerjain_input.dart';

class ServiceDetailScreen extends StatefulWidget {
  final String id;
  const ServiceDetailScreen({super.key, required this.id});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  bool _showFullDesc = false;
  final String _dummyDesc =
      "Layanan desain logo profesional untuk startup dan UMKM. Proses cepat 3 hari kerja, garansi revisi sampai puas. Cocok untuk branding awal dan rebranding.\n\nMendapatkan file source (.ai), PNG transparan, dan guideline dasar. Portofolio dapat dilihat di bawah.";

  void _showBookingSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.dark,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.lightGray, width: 1),
            ),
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
              Text(
                'Buat Booking',
                style: AppTextStyles.headingLarge.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 16),

              // Service Summary
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.midGray,
                  border: Border.all(color: AppColors.lightGray, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Logo Design Profesional',
                      style: AppTextStyles.bodyMedium,
                    ),
                    Text(
                      'Rp 350.000',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Tanggal Booking
              Text(
                'Tanggal Booking',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textGray,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () async {
                  await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                    builder: (context, child) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          colorScheme: const ColorScheme.dark(
                            primary: AppColors.red,
                            onPrimary: AppColors.white,
                            surface: AppColors.dark,
                            onSurface: AppColors.white,
                          ),
                          dialogTheme: DialogThemeData(
                            backgroundColor: AppColors.dark,
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                },
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.midGray,
                    border: Border.all(color: AppColors.lightGray, width: 1),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Pilih tanggal',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.textGray,
                          fontSize: 15,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        LucideIcons.calendar,
                        color: AppColors.textGray,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Catatan
              KerjainInput(
                label: 'Catatan (opsional)',
                hint: 'Detail tambahan...',
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 24),

              // Total
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Rp 350.000',
                    style: AppTextStyles.headingLarge.copyWith(
                      color: AppColors.red,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              KerjainButton(
                label: 'Konfirmasi Booking',
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Booking berhasil!',
                        style: TextStyle(color: AppColors.white),
                      ),
                      backgroundColor: AppColors.red,
                    ),
                  );
                  context.go('/bookings/new_booking_id');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppColors.black,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () => context.pop(),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.dark,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.lightGray, width: 1),
                  ),
                  child: const Icon(
                    LucideIcons.arrowLeft,
                    color: AppColors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(LucideIcons.share2, color: AppColors.white),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.midGray,
                child: const Center(
                  child: Icon(
                    LucideIcons.image,
                    color: AppColors.textGray,
                    size: 48,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.midGray,
                      border: Border.all(color: AppColors.red, width: 1),
                    ),
                    child: Text(
                      'DESAIN'.toUpperCase(),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.red,
                        fontSize: 11,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Logo Design Profesional untuk Startup',
                    style: AppTextStyles.displayLarge.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.star,
                        color: AppColors.red,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '4.8',
                        style: AppTextStyles.bodyMedium.copyWith(fontSize: 13),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '(42 ulasan)',
                        style: AppTextStyles.bodySmall.copyWith(fontSize: 13),
                      ),
                      const Spacer(),
                      Text(
                        'Rp 350.000',
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: AppColors.red,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  Container(
                    height: 1,
                    color: AppColors.lightGray,
                    margin: const EdgeInsets.symmetric(vertical: 16),
                  ),

                  // Freelancer Row
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.red,
                        child: Text(
                          'B',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Budi Santoso',
                            style: AppTextStyles.bodyLarge.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'Graphic Designer',
                            style: AppTextStyles.bodySmall.copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 32),
                          side: const BorderSide(color: AppColors.red),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: Text(
                          'Lihat Profil',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.red,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),

                  Container(
                    height: 1,
                    color: AppColors.lightGray,
                    margin: const EdgeInsets.symmetric(vertical: 16),
                  ),

                  // Description
                  Text(
                    'Deskripsi',
                    style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _dummyDesc,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textGray,
                      height: 1.6,
                    ),
                    maxLines: _showFullDesc ? null : 3,
                    overflow: _showFullDesc ? null : TextOverflow.fade,
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => setState(() => _showFullDesc = !_showFullDesc),
                    child: Text(
                      _showFullDesc ? 'Sembunyikan' : 'Selengkapnya',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.red,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Portofolio
                  Text(
                    'Portofolio',
                    style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 300,
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.midGray,
                            border: Border.all(
                              color: AppColors.lightGray,
                              width: 1,
                            ),
                          ),
                          child: const Icon(
                            LucideIcons.image,
                            color: AppColors.textGray,
                            size: 32,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Ulasan
                  Text(
                    'Ulasan Klien',
                    style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        '4.8',
                        style: AppTextStyles.displayLarge.copyWith(
                          color: AppColors.red,
                          fontSize: 40,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          children: List.generate(5, (index) {
                            return Row(
                              children: [
                                Text(
                                  '${5 - index}',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontSize: 11,
                                  ),
                                ),
                                const Icon(
                                  LucideIcons.star,
                                  color: AppColors.textGray,
                                  size: 10,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: LinearProgressIndicator(
                                    value: (5 - index) / 5,
                                    color: AppColors.red,
                                    backgroundColor: AppColors.lightGray,
                                    minHeight: 4,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${(5 - index) * 10}%',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Reviews list
                  ...List.generate(3, (index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.dark,
                        border: Border.all(
                          color: AppColors.lightGray,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 14,
                                backgroundColor: AppColors.midGray,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Client Name',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '12 Mei 2026',
                                style: AppTextStyles.bodySmall.copyWith(
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: List.generate(
                              5,
                              (starIdx) => const Icon(
                                LucideIcons.star,
                                color: AppColors.red,
                                size: 12,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Hasil memuaskan, sangat profesional.',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textGray,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 80), // spacing for bottom bar
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: const BoxDecoration(
          color: AppColors.dark,
          border: Border(top: BorderSide(color: AppColors.lightGray, width: 1)),
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Harga mulai',
                  style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
                ),
                Text(
                  'Rp 350.000',
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: 160,
              height: 48,
              child: KerjainButton(
                label: 'Pesan Sekarang',
                onPressed: _showBookingSheet,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
