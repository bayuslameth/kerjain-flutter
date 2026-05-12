import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class MyServicesScreen extends StatefulWidget {
  const MyServicesScreen({super.key});

  @override
  State<MyServicesScreen> createState() => _MyServicesScreenState();
}

class _MyServicesScreenState extends State<MyServicesScreen> {
  final List<Map<String, dynamic>> _myServices = [
    {
      'id': '1',
      'title': 'Logo Design Profesional',
      'category': 'Desain',
      'price': 'Rp 350.000',
      'is_active': true,
    },
    {
      'id': '2',
      'title': 'Web Development Company Profile',
      'category': 'Programming',
      'price': 'Rp 1.500.000',
      'is_active': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        title: Text('Layanan Saya', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.white),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.plus, color: AppColors.red),
            onPressed: () => context.go('/services/create'),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.lightGray, height: 1),
        ),
      ),
      body: _myServices.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(LucideIcons.briefcase, color: AppColors.textGray, size: 48),
                  const SizedBox(height: 16),
                  Text('Belum ada layanan', style: AppTextStyles.headingLarge.copyWith(fontSize: 16)),
                ],
              ),
            )
          : RefreshIndicator(
              color: AppColors.red,
              backgroundColor: AppColors.dark,
              onRefresh: () async {
                await Future.delayed(const Duration(seconds: 1));
              },
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount: _myServices.length,
                itemBuilder: (context, index) {
                  final service = _myServices[index];
                  final isActive = service['is_active'] as bool;

                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.dark,
                      border: Border.all(color: AppColors.lightGray, width: 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          color: AppColors.midGray,
                          child: const Icon(LucideIcons.image, color: AppColors.textGray),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        service['title'],
                                        style: AppTextStyles.bodyLarge.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: isActive ? AppColors.red : AppColors.midGray,
                                        border: isActive ? null : Border.all(color: AppColors.lightGray),
                                      ),
                                      child: Text(
                                        isActive ? 'AKTIF' : 'NONAKTIF',
                                        style: AppTextStyles.bodySmall.copyWith(
                                          color: isActive ? AppColors.white : AppColors.textGray,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(service['category'], style: AppTextStyles.bodySmall.copyWith(color: AppColors.textGray, fontSize: 12)),
                                const SizedBox(height: 4),
                                Text(service['price'], style: AppTextStyles.bodyLarge.copyWith(color: AppColors.red, fontSize: 14, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(LucideIcons.pencil, color: AppColors.textGray, size: 18),
                                onPressed: () => context.go('/services/edit/${service['id']}'),
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.all(4),
                              ),
                              const SizedBox(height: 8),
                              IconButton(
                                icon: const Icon(LucideIcons.trash2, color: AppColors.red, size: 18),
                                onPressed: () {
                                  // Delete dialog
                                },
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.all(4),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}
