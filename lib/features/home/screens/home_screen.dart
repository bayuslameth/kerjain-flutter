import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../shared/widgets/service_card.dart';
import '../../../shared/widgets/freelancer_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Semua';
  int _currentBannerPage = 0;
  final PageController _pageController = PageController();

  final List<String> _categories = [
    'Semua', 'Desain', 'Fotografi', 'Web Dev', 'Video', 'Penulisan', 'Marketing', 'Lainnya'
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final userName = user?.name.split(' ').first ?? 'Guest';
    final initials = userName.isNotEmpty ? userName[0].toUpperCase() : 'G';

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App Bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Halo, $userName 👋',
                              style: AppTextStyles.headingLarge.copyWith(fontSize: 18),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Mau cari jasa apa hari ini?',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textGray,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: AppColors.red,
                              child: Text(
                                initials,
                                style: AppTextStyles.bodyLarge.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: AppColors.red,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.black, width: 2),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GestureDetector(
                      onTap: () {
                        // Action for searching
                      },
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.midGray,
                          border: Border.all(color: AppColors.lightGray, width: 1),
                          borderRadius: BorderRadius.zero,
                        ),
                        child: Row(
                          children: [
                            const Icon(LucideIcons.search, color: AppColors.textGray, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'Cari layanan, freelancer...',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textGray,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Category Chips
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Kategori',
                      style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: _categories.map((cat) {
                        final isSelected = _selectedCategory == cat;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = cat),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.red : AppColors.midGray,
                              border: Border.all(
                                color: isSelected ? AppColors.red : AppColors.lightGray,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.zero,
                            ),
                            child: Text(
                              cat,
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
                  const SizedBox(height: 24),

                  // Banner Section
                  SizedBox(
                    height: 160,
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() => _currentBannerPage = index);
                      },
                      children: [
                        _buildBannerCard('Populer Minggu Ini', 'Layanan desain grafis', 'TRENDING'),
                        _buildBannerCard('Freelancer Baru', 'Temukan talenta segar', 'NEW'),
                        _buildBannerCard('Promo Spesial', 'Diskon hingga 50%', 'PROMO'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (index) {
                      final isActive = _currentBannerPage == index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isActive ? 24 : 8,
                        height: 3,
                        color: isActive ? AppColors.red : AppColors.lightGray,
                      );
                    }),
                  ),
                  const SizedBox(height: 32),

                  // Layanan Populer
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Layanan Populer',
                          style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Lihat Semua',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.red,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: const [
                        ServiceCard(
                          id: '1',
                          category: 'Desain',
                          title: 'Logo Design Professional untuk Startup',
                          freelancerName: 'Budi Santoso',
                          freelancerInitials: 'B',
                          price: 'Rp 500.000',
                        ),
                        ServiceCard(
                          id: '2',
                          category: 'Web Dev',
                          title: 'Bikin Website Company Profile',
                          freelancerName: 'Dewi Lestari',
                          freelancerInitials: 'D',
                          price: 'Rp 1.500.000',
                        ),
                        ServiceCard(
                          id: '3',
                          category: 'Video',
                          title: 'Video Editing Youtube & Reels',
                          freelancerName: 'Reza Rahardian',
                          freelancerInitials: 'R',
                          price: 'Rp 300.000',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Freelancer Terbaik
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Freelancer Terbaik',
                          style: AppTextStyles.headingLarge.copyWith(fontSize: 16),
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Lihat Semua',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.red,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: const [
                        FreelancerCard(
                          name: 'Budi Santoso',
                          initials: 'B',
                          category: 'Graphic Designer',
                          rating: '4.9',
                          reviews: '24',
                        ),
                        FreelancerCard(
                          name: 'Dewi Lestari',
                          initials: 'D',
                          category: 'Web Developer',
                          rating: '5.0',
                          reviews: '48',
                        ),
                        FreelancerCard(
                          name: 'Reza Rahardian',
                          initials: 'R',
                          category: 'Video Editor',
                          rating: '4.8',
                          reviews: '16',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerCard(String title, String subtitle, String label) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.dark,
        border: Border.all(color: AppColors.lightGray, width: 1),
        borderRadius: BorderRadius.zero,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: AppTextStyles.labelRed.copyWith(fontSize: 11),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: AppTextStyles.headingLarge.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textGray,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 60,
            height: 60,
            color: AppColors.red,
          ),
        ],
      ),
    );
  }
}
