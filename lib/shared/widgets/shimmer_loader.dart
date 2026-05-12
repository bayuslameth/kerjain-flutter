import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../core/constants/app_colors.dart';

class ShimmerLoader extends StatelessWidget {
  final Widget child;
  
  const ShimmerLoader({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.midGray,
      highlightColor: AppColors.lightGray,
      child: child,
    );
  }
}

class ShimmerServiceCard extends StatelessWidget {
  const ShimmerServiceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerLoader(
      child: Container(
        width: 160,
        height: 240,
        decoration: BoxDecoration(
          color: AppColors.dark,
          border: Border.all(color: AppColors.lightGray, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 120, color: AppColors.midGray),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(width: 120, height: 14, color: AppColors.midGray),
                  const SizedBox(height: 4),
                  Container(width: 80, height: 14, color: AppColors.midGray),
                  const SizedBox(height: 8),
                  Container(width: 100, height: 12, color: AppColors.midGray),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
