import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

enum BadgeType { pending, accepted, rejected, done }

class KerjainBadge extends StatelessWidget {
  final String label;
  final BadgeType type;

  const KerjainBadge({
    super.key,
    required this.label,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _getBgColor(),
        border: Border.all(
          color: _getBorderColor(),
          width: 1,
        ),
        borderRadius: BorderRadius.zero,
      ),
      child: Text(
        label.toUpperCase(),
        style: AppTextStyles.bodySmall.copyWith(
          color: _getTextColor(),
          fontSize: 11,
          letterSpacing: 1,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getBgColor() {
    switch (type) {
      case BadgeType.pending:
        return AppColors.midGray;
      case BadgeType.accepted:
        return AppColors.red;
      case BadgeType.rejected:
        return AppColors.midGray;
      case BadgeType.done:
        return AppColors.white;
    }
  }

  Color _getTextColor() {
    switch (type) {
      case BadgeType.pending:
        return AppColors.textGray;
      case BadgeType.accepted:
        return AppColors.white;
      case BadgeType.rejected:
        return AppColors.red;
      case BadgeType.done:
        return AppColors.black;
    }
  }

  Color _getBorderColor() {
    switch (type) {
      case BadgeType.pending:
        return AppColors.lightGray;
      case BadgeType.accepted:
        return AppColors.red;
      case BadgeType.rejected:
        return AppColors.red;
      case BadgeType.done:
        return AppColors.white;
    }
  }
}
