import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class ServiceCard extends StatelessWidget {
  final String id;
  final String category;
  final String title;
  final String freelancerName;
  final String freelancerInitials;
  final String price;

  const ServiceCard({
    super.key,
    required this.id,
    required this.category,
    required this.title,
    required this.freelancerName,
    required this.freelancerInitials,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/services/$id'),
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: AppColors.dark,
          border: Border.all(color: AppColors.lightGray, width: 1),
          borderRadius: BorderRadius.zero,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Area
            Container(
              height: 100,
              width: double.infinity,
              color: AppColors.midGray,
              alignment: Alignment.topLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                color: AppColors.red,
                child: Text(
                  category.toUpperCase(),
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            // Body
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 10,
                        backgroundColor: AppColors.red,
                        child: Text(
                          freelancerInitials,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          freelancerName,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textGray,
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        'Mulai dari ',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textGray,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        price,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.red,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            // Bottom Action
            Container(
              height: 36,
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
                  color: AppColors.red,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
