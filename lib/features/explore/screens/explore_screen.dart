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
    'Terbaru', 'Harga Terendah', 'Harga Tertinggi', 'Rating Tertinggi'
  ];

  // Dummy list for grid
  final List<Map<String, String>> _dummyServices = List.generate(6, (index) => {
    'id': '$index',
    'title': 'Layanan Jasa Profesional $index',
    'category': 'Desain',
    'freelancer': 'Freelancer $index',
    'price': 'Rp ${(index+1)*100}.000',
  });

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.dark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.lightGray, width: 1)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Filter Layanan',
                style: AppTextStyles.headingLarge.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 24),
              Text('Kategori', style: AppTextStyles.bodyMedium),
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
              Text('Rentang Harga', style: AppTextStyles.bodyMedium),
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
                  const SizedBox(width: 12),
                  const Text('-', style: TextStyle(color: AppColors.textGray)),
                  const SizedBox(width: 12),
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
              Text('Rating Minimum', style: AppTextStyles.bodyMedium),
              const SizedBox(height: 12),
              Row(
                children: List.generate(5, (index) {
                  return const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(LucideIcons.star, color: AppColors.red, size: 24),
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
        );
      },
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.red : AppColors.midGray,
        border: Border.all(color: isSelected ? AppColors.red : AppColors.lightGray, width: 1),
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
                    style: AppTextStyles.displayLarge.copyWith(fontSize: 22),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(LucideIcons.slidersHorizontal, color: AppColors.white),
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
                suffixIcon: const Icon(LucideIcons.search, color: AppColors.textGray, size: 20),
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
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.red : AppColors.midGray,
                        border: Border.all(
                          color: isSelected ? AppColors.red : AppColors.lightGray,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        sort,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isSelected ? AppColors.white : AppColors.textGray,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Results Count
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${_dummyServices.length} layanan ditemukan',
                  style: AppTextStyles.bodySmall.copyWith(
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
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.65,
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
          border: Border.all(color: AppColors.lightGray, width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(LucideIcons.searchX, color: AppColors.textGray, size: 48),
            const SizedBox(height: 16),
            Text(
              'Tidak ada hasil',
              style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Coba kata kunci lain',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13),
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
        border: Border.all(color: AppColors.lightGray, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            width: double.infinity,
            color: AppColors.midGray,
            alignment: Alignment.topLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              color: AppColors.red,
              child: Text(
                item['category']!.toUpperCase(),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['title']!,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  item['freelancer']!,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textGray,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  item['price']!,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.red,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Container(
            height: 36,
            width: double.infinity,
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.red, width: 1)),
            ),
            alignment: Alignment.center,
            child: Text(
              'Pesan',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.red,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
