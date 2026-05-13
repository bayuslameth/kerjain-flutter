import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/kerjain_input.dart';
import '../../../shared/widgets/kerjain_button.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedSort = 'Terbaru';

  final List<String> _sortOptions = [
    'Terbaru',
    'Harga Terendah',
    'Harga Tertinggi',
    'Rating Tertinggi',
  ];

  // Dummy list for grid
  final List<Map<String, String>> _dummyServices = List.generate(
    6,
    (index) => {
      'id': '$index',
      'title':
          'Layanan Jasa Profesional Profesional dan Terpercaya $index', // Teks lebih panjang untuk tes overflow
      'category': 'Desain',
      'freelancer': 'Freelancer $index',
      'price': 'Rp ${(index + 1) * 100}.000',
    },
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.dark,
      isScrollControlled: true, // Penting agar tidak tertutup keyboard
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ), // Sudut atas melengkung
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(
              context,
            ).viewInsets.bottom, // Penyesuaian keyboard
          ),
          child: Container(
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.lightGray, width: 1),
              ),
            ),
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header Bottom Sheet dengan drag handle indicator
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                      color: AppColors.lightGray,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(
                  'Filter Layanan',
                  style: AppTextStyles.headingLarge.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 24),
                Text(
                  'Kategori',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildFilterChip('Semua', true),
                    _buildFilterChip('Desain', false),
                    _buildFilterChip('Programming', false),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Rentang Harga',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: KerjainInput(
                        label: '',
                        hint: 'Rp Min',
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '-',
                        style: TextStyle(color: AppColors.textGray),
                      ),
                    ),
                    Expanded(
                      child: KerjainInput(
                        label: '',
                        hint: 'Rp Max',
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Rating Minimum',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: List.generate(5, (index) {
                    return const Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: Icon(
                        LucideIcons.star,
                        color: AppColors.red,
                        size: 28,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: KerjainButton(
                        label: 'Reset',
                        onPressed: () => Navigator.pop(context),
                        variant: ButtonVariant.outlined,
                        color: ButtonColor.white,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: KerjainButton(
                        label: 'Terapkan',
                        onPressed: () => Navigator.pop(context),
                        variant: ButtonVariant.solid,
                        color: ButtonColor.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.red : AppColors.midGray,
        borderRadius: BorderRadius.circular(20), // Bentuk pill (kapsul)
        border: Border.all(
          color: isSelected ? AppColors.red : AppColors.lightGray,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyles.bodyMedium.copyWith(
          color: isSelected ? AppColors.white : AppColors.textGray,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  Text(
                    'Jelajahi',
                    style: AppTextStyles.displayLarge.copyWith(fontSize: 24),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      LucideIcons.slidersHorizontal,
                      color: AppColors.white,
                    ),
                    onPressed: _showFilterBottomSheet,
                  ),
                ],
              ),
            ),

            // Search Input
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: KerjainInput(
                label: '',
                hint: 'Cari layanan, freelancer...',
                controller: _searchController,
                suffixIcon: const Icon(
                  LucideIcons.search,
                  color: AppColors.textGray,
                  size: 20,
                ),
                onChanged: (val) {
                  setState(() {});
                },
              ),
            ),
            const SizedBox(height: 16),

            // Sort Filter Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: _sortOptions.map((sort) {
                  final isSelected = _selectedSort == sort;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedSort = sort),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.red : AppColors.midGray,
                        borderRadius: BorderRadius.circular(20), // Bentuk pill
                        border: Border.all(
                          color: isSelected
                              ? AppColors.red
                              : AppColors.lightGray,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        sort,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isSelected
                              ? AppColors.white
                              : AppColors.textGray,
                          fontSize: 13,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),

            // Results Count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${_dummyServices.length} layanan ditemukan',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textGray,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Results Grid
            Expanded(
              child: _dummyServices.isEmpty
                  ? _buildEmptyState()
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16, // Spasi diperlebar sedikit
                            crossAxisSpacing: 16,
                            childAspectRatio:
                                0.58, // Disesuaikan agar isi card tidak overflow
                          ),
                      itemCount: _dummyServices.length,
                      itemBuilder: (context, index) {
                        final item = _dummyServices[index];
                        return _buildGridCard(item);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: AppColors.dark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.lightGray, width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              LucideIcons.searchX,
              color: AppColors.textGray,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              'Tidak ada hasil',
              style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Coba kata kunci atau filter lain',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textGray,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridCard(Map<String, String> item) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(
          12,
        ), // Memberikan sudut melengkung pada card
        border: Border.all(color: AppColors.lightGray, width: 1),
      ),
      clipBehavior:
          Clip.antiAlias, // Agar konten dalam mengikuti lengkungan border
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bagian Gambar Placeholder
          Container(
            height: 110,
            width: double.infinity,
            color: AppColors.midGray,
            alignment: Alignment.topLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: const BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(12), // Detail kecil melengkung
                ),
              ),
              child: Text(
                item['category']!.toUpperCase(),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),

          // Bagian Informasi Teks dibungkus Expanded
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title']!,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['freelancer']!,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textGray,
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(), // Aman karena di dalam Expanded
                  Text(
                    item['price']!,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.red,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Tombol Pesan Interaktif
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                // TODO: Aksi pesan
              },
              child: Container(
                height: 40,
                width: double.infinity,
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppColors.lightGray, width: 1),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Pesan',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors
                        .white, // Jika mau solid bisa diganti backgroundnya
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
