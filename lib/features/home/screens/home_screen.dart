import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/providers/auth_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Semua';

  final List<String> _categories = [
    'Semua',
    'Desain',
    'Fotografi',
    'Web Dev',
    'Video',
    'Penulisan',
    'Marketing',
  ];

  final List<Map<String, dynamic>> _services = [
    {
      'title': 'UI/UX Mobile Design',
      'category': 'Desain',
      'price': 'Rp350K',
      'rating': '4.9',
      'freelancer': 'Raka Studio',
    },
    {
      'title': 'Foto Event & Wisuda',
      'category': 'Fotografi',
      'price': 'Rp500K',
      'rating': '4.8',
      'freelancer': 'Malpoisz',
    },
    {
      'title': 'Landing Page Modern',
      'category': 'Web Dev',
      'price': 'Rp1.2JT',
      'rating': '5.0',
      'freelancer': 'Bayu Dev',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    if (user == null) {
      return const Scaffold(
        backgroundColor: AppColors.black,
        body: Center(child: CircularProgressIndicator(color: AppColors.red)),
      );
    }

    final userName = user.name.split(' ').first;
    final initials = userName.isNotEmpty ? userName[0].toUpperCase() : 'U';

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.red,
          backgroundColor: AppColors.dark,
          onRefresh: () async {
            await Future.delayed(const Duration(milliseconds: 800));
          },
          child: CustomScrollView(
            slivers: [
              /// HEADER
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// TOP BAR
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'KERJA//IN',
                                  style: AppTextStyles.headingLarge.copyWith(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Temukan freelancer terbaik hari ini.',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textGray,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// PROFILE
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.red,
                              border: Border.all(
                                color: AppColors.lightGray,
                                width: 1,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              initials,
                              style: AppTextStyles.headingLarge.copyWith(
                                color: AppColors.white,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      /// HERO CARD
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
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
                            Text(
                              'HALO $userName',
                              style: AppTextStyles.labelRed.copyWith(
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Kerjakan ide.\nBangun relasi.\nHasilkan karya.',
                              style: AppTextStyles.displayLarge.copyWith(
                                fontSize: 30,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Eksplor layanan profesional mulai dari desain, fotografi, web development hingga digital marketing.',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.textGray,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 24),

                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: AppColors.red,
                                      border: Border.all(color: AppColors.red),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Eksplor Sekarang',
                                        style: AppTextStyles.bodyMedium
                                            .copyWith(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.lightGray,
                                    ),
                                  ),
                                  child: const Icon(
                                    LucideIcons.arrowRight,
                                    color: AppColors.white,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// SEARCH
                      Container(
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.dark,
                          border: Border.all(
                            color: AppColors.lightGray,
                            width: 1,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            const Icon(
                              LucideIcons.search,
                              color: AppColors.textGray,
                              size: 18,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.white,
                                ),
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Cari layanan atau freelancer...',
                                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textGray,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// CATEGORY
                      SizedBox(
                        height: 42,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _categories.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final category = _categories[index];
                            final active = _selectedCategory == category;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedCategory = category;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.red
                                      : AppColors.dark,
                                  border: Border.all(
                                    color: active
                                        ? AppColors.red
                                        : AppColors.lightGray,
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  category,
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: active
                                        ? AppColors.white
                                        : AppColors.textGray,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// TRENDING
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Trending Services',
                        style: AppTextStyles.headingLarge.copyWith(
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        'Lihat Semua',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.red,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// SERVICES
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList.builder(
                  itemCount: _services.length,
                  itemBuilder: (context, index) {
                    final service = _services[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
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
                          /// THUMBNAIL
                          Container(
                            height: 140,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.midGray,
                              border: Border.all(color: AppColors.lightGray),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              LucideIcons.image,
                              color: AppColors.textGray,
                              size: 32,
                            ),
                          ),

                          const SizedBox(height: 16),

                          /// CATEGORY
                          Text(
                            service['category'],
                            style: AppTextStyles.labelRed.copyWith(
                              fontSize: 10,
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// TITLE
                          Text(
                            service['title'],
                            style: AppTextStyles.headingLarge.copyWith(
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 8),

                          /// FREELANCER
                          Row(
                            children: [
                              const Icon(
                                LucideIcons.user,
                                color: AppColors.textGray,
                                size: 14,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                service['freelancer'],
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.textGray,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          /// FOOTER
                          Row(
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    LucideIcons.star,
                                    color: AppColors.red,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    service['rating'],
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                service['price'],
                                style: AppTextStyles.headingLarge.copyWith(
                                  color: AppColors.red,
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              /// BOTTOM SPACE
              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),
        ),
      ),
    );
  }
}
