import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class FreelancerCard extends StatelessWidget {
  final String name;
  final String initials;
  final String category;
  final String rating;
  final String reviews;

  const FreelancerCard({
    super.key,
    required this.name,
    required this.initials,
    required this.category,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: AppColors.dark,
        border: Border.all(color: AppColors.lightGray, width: 1),
        borderRadius: BorderRadius.zero,
      ),
      child: Column(
        children: [
          // Top Area
          Container(
            height: 80,
            width: double.infinity,
            color: AppColors.midGray,
            alignment: Alignment.center,
            child: CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.red,
              child: Text(
                initials,
                style: AppTextStyles.displayMedium.copyWith(
                  fontSize: 20,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
          // Body Area
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  category,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textGray,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(LucideIcons.star, color: AppColors.red, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.white,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '($reviews)',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textGray,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  height: 2,
                  width: 30,
                  color: AppColors.red,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
